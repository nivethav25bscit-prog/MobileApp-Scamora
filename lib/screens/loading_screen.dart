import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';

/// Loading screen displayed while checking the saved user session.
class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(ScamoraSpacing.lg),
              decoration: BoxDecoration(
                color: ScamoraColors.deepNavy,
                shape: BoxShape.circle,
                border: Border.all(
                  color: ScamoraColors.neonCyan.withValues(alpha: 0.6),
                  width: 1.5,
                ),
                boxShadow: ScamoraShadows.cyanGlow,
              ),
              child: const Icon(
                Icons.verified_user_outlined,
                size: 44,
                color: ScamoraColors.emeraldGreen,
              ),
            ),
            const SizedBox(height: ScamoraSpacing.lg),
            Text(
              'SCAMORA',
              style: ScamoraTypography.headlineLarge.copyWith(
                letterSpacing: 4.0,
                color: ScamoraColors.white,
              ),
            ),
            const SizedBox(height: ScamoraSpacing.lg),
            const SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation<Color>(
                  ScamoraColors.neonCyan,
                ),
              ),
            ),
            const SizedBox(height: ScamoraSpacing.md),
            Text(
              'Checking session...',
              style: ScamoraTypography.bodyMedium.copyWith(
                color: ScamoraColors.skyBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
