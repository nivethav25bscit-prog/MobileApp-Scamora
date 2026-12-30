import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:scamora/main.dart';
import 'package:scamora/screens/welcome_screen.dart';
import 'package:scamora/theme/theme.dart';

void main() {
  testWidgets('ScamoraApp renders WelcomeScreen with official theme', (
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
  });
}
