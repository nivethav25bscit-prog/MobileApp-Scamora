import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:scamora/main.dart';
import 'package:scamora/navigation/app_navigator.dart';
import 'package:scamora/screens/home_screen.dart';
import 'package:scamora/screens/login_screen.dart';
import 'package:scamora/screens/register_screen.dart';
import 'package:scamora/screens/welcome_screen.dart';
import 'package:scamora/theme/theme.dart';
import 'package:scamora/utils/validation.dart';

void main() {
  test('ScamoraValidation validates name, email, password, and confirm', () {
    expect(ScamoraValidation.validateName(''), isNotNull);
    expect(ScamoraValidation.validateName('A'), isNotNull);
    expect(ScamoraValidation.validateName('Alex'), isNull);

    expect(ScamoraValidation.validateEmail(''), isNotNull);
    expect(ScamoraValidation.validateEmail('invalid-email'), isNotNull);
    expect(ScamoraValidation.validateEmail('user@scamora.app'), isNull);

    expect(ScamoraValidation.validatePassword(''), isNotNull);
    expect(ScamoraValidation.validatePassword('12345'), isNotNull);
    expect(ScamoraValidation.validatePassword('secret123'), isNull);

    expect(
      ScamoraValidation.validateConfirmPassword('different', 'secret123'),
      'Passwords do not match',
    );
    expect(
      ScamoraValidation.validateConfirmPassword('secret123', 'secret123'),
      isNull,
    );
  });

  testWidgets('AuthStack navigates between Welcome, Login, and Register', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ScamoraApp());

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.title, 'Scamora');
    expect(
      materialApp.theme?.scaffoldBackgroundColor,
      ScamoraColors.midnightBlack,
    );

    expect(find.byType(AuthStack), findsOneWidget);
    expect(find.byType(WelcomeScreen), findsOneWidget);

    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, 'Register'));
    await tester.pumpAndSettle();
    expect(find.byType(RegisterScreen), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, 'Login'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('Invalid Login submission shows field errors and stays on Login', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ScamoraApp());

    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pump();

    expect(find.text('Please enter your email address'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(AppStack), findsNothing);
  });

  testWidgets('Login transitions from AuthStack to AppStack and Logout returns', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ScamoraApp());

    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'user@scamora.app');
    await tester.enterText(fields.at(1), 'secret123');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.byType(AppStack), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Signed in as user@scamora.app'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.logout_rounded));
    await tester.pumpAndSettle();

    expect(find.byType(AuthStack), findsOneWidget);
    expect(find.byType(WelcomeScreen), findsOneWidget);
  });
}
