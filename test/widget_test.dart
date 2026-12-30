import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:scamora/main.dart';
import 'package:scamora/screens/login_screen.dart';
import 'package:scamora/screens/register_screen.dart';
import 'package:scamora/screens/welcome_screen.dart';
import 'package:scamora/theme/theme.dart';

void main() {
  testWidgets('ScamoraApp renders WelcomeScreen and navigates to LoginScreen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ScamoraApp());

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.title, 'Scamora');
    expect(
      materialApp.theme?.scaffoldBackgroundColor,
      ScamoraColors.midnightBlack,
    );

    expect(find.byType(WelcomeScreen), findsOneWidget);
    expect(find.text('SCAMORA'), findsOneWidget);
    expect(find.text('Stay Alert. Stay Safe. Stop Scams.'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
    expect(find.widgetWithText(OutlinedButton, 'Register'), findsOneWidget);

    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Remember me'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Register'), findsOneWidget);
  });

  testWidgets('WelcomeScreen navigates to RegisterScreen with all fields', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ScamoraApp());

    await tester.tap(find.widgetWithText(OutlinedButton, 'Register'));
    await tester.pumpAndSettle();

    expect(find.byType(RegisterScreen), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);
    expect(find.text('I agree to the Terms and Conditions'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Register'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Login'), findsOneWidget);
  });

  testWidgets('LoginScreen toggles password visibility and Remember me', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ScamoraTheme.darkTheme,
        home: const LoginScreen(),
      ),
    );

    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pump();
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);

    final checkbox = tester.widget<Checkbox>(find.byType(Checkbox));
    expect(checkbox.value, isFalse);
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    final updatedCheckbox = tester.widget<Checkbox>(find.byType(Checkbox));
    expect(updatedCheckbox.value, isTrue);
  });
}
