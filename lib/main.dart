import 'package:material_ui/material_ui.dart';
import 'navigation/app_navigator.dart';
import 'theme/theme.dart';

void main() {
  runApp(const ScamoraApp());
}

class ScamoraApp extends StatelessWidget {
  const ScamoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scamora',
      debugShowCheckedModeBanner: false,
      theme: ScamoraTheme.darkTheme,
      home: const ScamoraNavigator(),
    );
  }
}
