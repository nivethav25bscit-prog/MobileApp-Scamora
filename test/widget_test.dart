import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:scamora/main.dart';
import 'package:scamora/navigation/app_navigator.dart';
import 'package:scamora/screens/home_screen.dart';
import 'package:scamora/screens/login_screen.dart';
import 'package:scamora/screens/register_screen.dart';
import 'package:scamora/screens/welcome_screen.dart';
import 'package:scamora/theme/theme.dart';

void main() {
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
