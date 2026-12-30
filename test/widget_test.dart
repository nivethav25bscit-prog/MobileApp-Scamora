import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:scamora/context/auth_context.dart';
import 'package:scamora/main.dart';
import 'package:scamora/navigation/app_navigator.dart';
import 'package:scamora/screens/home_screen.dart';
import 'package:scamora/screens/loading_screen.dart';
import 'package:scamora/screens/login_screen.dart';
import 'package:scamora/screens/register_screen.dart';
import 'package:scamora/screens/welcome_screen.dart';
import 'package:scamora/theme/theme.dart';
import 'package:scamora/utils/validation.dart';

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

    final unknown = await auth.login(
      email: 'missing@scamora.app',
      password: 'password123',
    );
    expect(unknown.success, isFalse);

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
    expect(find.text('Checking session...'), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.byType(AppStack), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Welcome, Alex'), findsOneWidget);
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
    expect(find.text('Signed in as alex@scamora.app'), findsOneWidget);
  });
}
