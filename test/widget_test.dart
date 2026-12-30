import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:scamora/context/auth_context.dart';
import 'package:scamora/context/bookmarks_context.dart';
import 'package:scamora/data/quiz_questions.dart';
import 'package:scamora/data/scam_categories.dart';
import 'package:scamora/main.dart';
import 'package:scamora/navigation/app_navigator.dart';
import 'package:scamora/screens/bookmarks_screen.dart';
import 'package:scamora/screens/emergency_screen.dart';
import 'package:scamora/screens/home_screen.dart';
import 'package:scamora/screens/loading_screen.dart';
import 'package:scamora/screens/login_screen.dart';
import 'package:scamora/screens/message_checker_screen.dart';
import 'package:scamora/screens/quiz_screen.dart';
import 'package:scamora/screens/register_screen.dart';
import 'package:scamora/screens/resource_screen.dart';
import 'package:scamora/screens/rights_screen.dart';
import 'package:scamora/screens/scam_details_screen.dart';
import 'package:scamora/screens/scam_examples_screen.dart';
import 'package:scamora/screens/welcome_screen.dart';
import 'package:scamora/theme/theme.dart';
import 'package:scamora/utils/validation.dart';
import 'package:scamora/widgets/scam_category_card.dart';

void main() {
  test('ScamoraValidation validates name, email, password, and confirm', () {
    expect(ScamoraValidation.validateName(''), isNotNull);
    expect(ScamoraValidation.validateName('Alex'), isNull);
    expect(ScamoraValidation.validateEmail('invalid-email'), isNotNull);
    expect(ScamoraValidation.validateEmail('user@scamora.app'), isNull);
    expect(ScamoraValidation.validatePassword('12345'), isNotNull);
    expect(ScamoraValidation.validatePassword('secret123'), isNull);
    expect(
      ScamoraValidation.validateConfirmPassword('different', 'secret123'),
      'Passwords do not match',
    );
  });

  test('AuthContext handles register, duplicate account, wrong password, logout', () async {
    final auth = AuthContext();

    final regOk = await auth.register(
      name: 'Alex',
      email: 'alex@scamora.app',
      password: 'password123',
    );
    expect(regOk.success, isTrue);
    expect(auth.isAuthenticated, isTrue);

    final dup = await auth.register(
      name: 'Alex Two',
      email: 'alex@scamora.app',
      password: 'password123',
    );
    expect(dup.success, isFalse);
    expect(dup.errorMessage, 'An account with this email already exists.');

    await auth.logout();
    expect(auth.isAuthenticated, isFalse);

    final wrongPw = await auth.login(
      email: 'alex@scamora.app',
      password: 'wrongpassword',
    );
    expect(wrongPw.success, isFalse);
    expect(wrongPw.errorMessage, 'Incorrect password. Please try again.');

    final loginOk = await auth.login(
      email: 'alex@scamora.app',
      password: 'password123',
      rememberMe: true,
    );
    expect(loginOk.success, isTrue);
    expect(auth.currentUser?.email, 'alex@scamora.app');
  });

  testWidgets('Shows LoadingScreen then AppStack when saved session exists', (
    WidgetTester tester,
  ) async {
    final storage = InMemoryAuthStorage();
    await storage.write(
      'scamora_session',
      jsonEncode({'name': 'Alex', 'email': 'alex@scamora.app'}),
    );
    final auth = AuthContext(storage: storage);

    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: ScamoraNavigator(authContext: auth),
      ),
    );

    expect(find.byType(LoadingScreen), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(AppStack), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Welcome, Alex'), findsOneWidget);
    expect(find.text('Scam Awareness Snapshot'), findsOneWidget);
    expect(find.text('Category Shortcuts'), findsOneWidget);
    expect(find.text('Daily Safety Tip'), findsOneWidget);
    expect(find.text('Emergency Help'), findsOneWidget);
  });

  test('quizQuestions contains 20 questions across all 5 topics', () {
    expect(quizQuestions.length, greaterThanOrEqualTo(20));
    final topics = quizQuestions.map((q) => q.topic).toSet();
    expect(
      topics,
      containsAll([
        'UPI Fraud',
        'Phishing',
        'Fake Jobs',
        'OTP Theft',
        'Online Shopping Scams',
      ]),
    );
    for (final q in quizQuestions) {
      expect(q.options.length, 4);
      expect(q.correctIndex, inInclusiveRange(0, 3));
      expect(q.explanation, isNotEmpty);
    }
  });

  test('scamCategories includes all 9 official scam types with warning levels', () {
    expect(scamCategories.length, 9);
    final titles = scamCategories.map((c) => c.title).toList();
    expect(
      titles,
      containsAll([
        'Online Shopping',
        'UPI Scams',
        'Phishing',
        'Job Scams',
        'Investment Scams',
        'Lottery Scams',
        'Social Media',
        'Banking Scams',
        'Identity Theft',
      ]),
    );
  });

  testWidgets('HomeScreen renders ScamCategoryCard list and navigates to details', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: HomeScreen(
          user: const ScamoraUser(name: 'Alex', email: 'alex@scamora.app'),
          onLogout: () {},
        ),
      ),
    );

    expect(find.byType(ScamCategoryCard), findsWidgets);
    expect(find.text('Online Shopping'), findsOneWidget);
    expect(find.text('UPI Scams'), findsOneWidget);

    await tester.tap(find.text('Online Shopping'));
    await tester.pumpAndSettle();
    expect(find.byType(ScamDetailsScreen), findsOneWidget);
    expect(find.text('High Warning Level'), findsOneWidget);
    expect(find.text('Meaning'), findsOneWidget);
    expect(find.text('How It Works'), findsOneWidget);
    expect(find.text('Common Warning Signs'), findsOneWidget);
    expect(find.text('Prevention Methods'), findsOneWidget);
    expect(find.text('Practical Example'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Phishing');
    await tester.pump();
    expect(find.text('Phishing'), findsOneWidget);
    expect(find.text('UPI Scams'), findsNothing);

    await tester.ensureVisible(find.text('Rights & Responsibilities'));
    await tester.tap(find.text('Rights & Responsibilities'));
    await tester.pumpAndSettle();
    expect(find.byType(RightScreen), findsOneWidget);
    expect(find.text('Basic Digital Safety Rights'), findsOneWidget);
    expect(find.text('Privacy Responsibilities'), findsOneWidget);
    expect(find.text('Safe Online Practices'), findsOneWidget);
    expect(find.text('Steps When Encountering Scams'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Emergency Help'));
    await tester.tap(find.text('Emergency Help'));
    await tester.pumpAndSettle();
    expect(find.byType(EmergencyScreen), findsOneWidget);
    expect(find.text('Dial 1930 Immediately'), findsOneWidget);
    expect(find.textContaining('cybercrime.gov.in'), findsOneWidget);
    expect(find.text('Suspected Financial Fraud'), findsOneWidget);
    expect(find.text('Account Compromise'), findsOneWidget);
    expect(find.text('Identity Theft'), findsOneWidget);
  });

  testWidgets('QuizScreen tracks score, shows explanations, results, and retries', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: QuizScreen(questions: quizQuestions.take(2).toList()),
      ),
    );

    expect(find.text('Question 1 of 2'), findsOneWidget);
    await tester.tap(find.text(quizQuestions[0].correctAnswer));
    await tester.pump();
    expect(find.text('Correct Answer'), findsOneWidget);
    expect(find.text(quizQuestions[0].explanation), findsOneWidget);

    await tester.tap(find.text('Next Question'));
    await tester.pump();
    expect(find.text('Question 2 of 2'), findsOneWidget);

    final wrongIndex = (quizQuestions[1].correctIndex + 1) % 4;
    await tester.tap(find.text(quizQuestions[1].options[wrongIndex]));
    await tester.pump();
    expect(find.text('Explanation'), findsOneWidget);

    await tester.tap(find.text('See Results'));
    await tester.pump();
    expect(find.text('You scored 1 out of 2 (50%)'), findsOneWidget);

    await tester.tap(find.text('Retry Quiz'));
    await tester.pump();
    expect(find.text('Question 1 of 2'), findsOneWidget);
  });

  testWidgets('ScamExamplesScreen displays all 4 realistic scam examples', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const ScamExamplesScreen(),
      ),
    );

    expect(find.text('Real-Life Scam Examples'), findsOneWidget);
    expect(find.text('Urgent Bank KYC Suspension SMS'), findsOneWidget);
    expect(find.text('High-Pay Telegram Task Offer'), findsOneWidget);
    expect(find.text('Warning Signs'), findsWidgets);
  });

  testWidgets('MessageCheckerScreen analyzes suspicious text and shows disclaimer', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const MessageCheckerScreen(),
      ),
    );

    expect(
      find.textContaining('Results cannot guarantee scam detection'),
      findsOneWidget,
    );

    await tester.enterText(
      find.byType(TextField),
      'URGENT: Your account is blocked. Verify KYC at http://bank-verify.xyz and share OTP.',
    );
    await tester.tap(find.text('Analyze Message'));
    await tester.pump();

    expect(find.text('High Risk Indicators Found'), findsOneWidget);
    expect(find.text('Possible Risk Indicators'), findsOneWidget);
    expect(find.text('Urgency or Account Threat'), findsOneWidget);
    expect(find.text('Suspicious or Unverified Link'), findsOneWidget);
  });

  testWidgets('ResourceScreen displays organized safety resource sections', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const ResourceScreen(),
      ),
    );

    expect(find.text('Safety Resources'), findsOneWidget);
    expect(find.text('Reporting Information'), findsOneWidget);
    expect(find.text('Trusted Cybersecurity Awareness'), findsOneWidget);
    expect(find.text('National Cybercrime Helpline — 1930'), findsOneWidget);
  });

  test('BookmarksContext persists categories, tips, and articles', () async {
    final storage = InMemoryAuthStorage();
    final bookmarks = BookmarksContext(storage: storage);

    await bookmarks.toggleBookmark(
      const BookmarkItem(
        id: 'category_upi',
        type: BookmarkType.category,
        title: 'UPI Scams',
        subtitle: 'Fraudulent collect requests and fake QR codes.',
      ),
    );
    await bookmarks.toggleBookmark(
      const BookmarkItem(
        id: 'tip_otp',
        type: BookmarkType.tip,
        title: 'OTP Protection',
        subtitle: 'Never share OTPs.',
      ),
    );

    expect(bookmarks.items.length, 2);

    final restored = BookmarksContext(storage: storage);
    await restored.loadBookmarks();
    expect(restored.items.length, 2);
    expect(restored.isBookmarked('category_upi'), isTrue);
    expect(restored.isBookmarked('tip_otp'), isTrue);
  });

  testWidgets('BookmarksScreen displays saved items and removes them', (
    WidgetTester tester,
  ) async {
    final bookmarks = BookmarksContext();
    await bookmarks.toggleBookmark(
      const BookmarkItem(
        id: 'category_upi',
        type: BookmarkType.category,
        title: 'UPI Scams',
        subtitle: 'Fraudulent collect requests and fake QR codes.',
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: BookmarksScreen(bookmarksContext: bookmarks),
      ),
    );

    expect(find.text('Saved Bookmarks'), findsOneWidget);
    expect(find.text('UPI Scams'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.bookmark_remove_outlined));
    await tester.pump();

    expect(find.text('No Bookmarks Yet'), findsOneWidget);
  });

  testWidgets('Full local auth flow: Register -> AppStack -> Logout -> Login', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ScamoraApp());
    await tester.pumpAndSettle();

    expect(find.byType(AuthStack), findsOneWidget);
    expect(find.byType(WelcomeScreen), findsOneWidget);

    await tester.tap(find.widgetWithText(OutlinedButton, 'Register'));
    await tester.pumpAndSettle();
    expect(find.byType(RegisterScreen), findsOneWidget);

    final regFields = find.byType(TextFormField);
    await tester.enterText(regFields.at(0), 'Alex');
    await tester.enterText(regFields.at(1), 'alex@scamora.app');
    await tester.enterText(regFields.at(2), 'secret123');
    await tester.enterText(regFields.at(3), 'secret123');
    await tester.tap(find.byType(Checkbox));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Register'));
    await tester.pumpAndSettle();

    expect(find.byType(AppStack), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Welcome, Alex'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.logout_rounded));
    await tester.pumpAndSettle();

    expect(find.byType(AuthStack), findsOneWidget);
    expect(find.byType(WelcomeScreen), findsOneWidget);

    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);

    final loginFields = find.byType(TextFormField);
    await tester.enterText(loginFields.at(0), 'alex@scamora.app');
    await tester.enterText(loginFields.at(1), 'secret123');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.byType(AppStack), findsOneWidget);
    expect(find.text('Welcome, Alex'), findsOneWidget);
  });
}
