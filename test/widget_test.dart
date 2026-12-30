// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:scamora/main.dart';
import 'package:scamora/theme/theme.dart';

void main() {
  testWidgets('ScamoraApp applies official Scamora dark theme', (WidgetTester tester) async {
    await tester.pumpWidget(const ScamoraApp());

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.title, 'Scamora');
    expect(materialApp.theme?.scaffoldBackgroundColor, ScamoraColors.midnightBlack);
    expect(materialApp.theme?.colorScheme.primary, ScamoraColors.neonCyan);
    expect(materialApp.theme?.colorScheme.secondary, ScamoraColors.emeraldGreen);
    expect(materialApp.theme?.colorScheme.surface, ScamoraColors.deepNavy);
    expect(materialApp.theme?.colorScheme.error, ScamoraColors.dangerRed);
  });
}
