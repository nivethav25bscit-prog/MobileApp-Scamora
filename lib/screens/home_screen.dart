import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';

/// Initial authenticated screen inside AppStack.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.userEmail,
    required this.onLogout,
  });

  final String userEmail;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('SCAMORA'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout_rounded, color: ScamoraColors.skyBlue),
            onPressed: onLogout,
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(ScamoraSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(ScamoraSpacing.lg),
                decoration: BoxDecoration(
                  color: ScamoraColors.deepNavy,
                  borderRadius: ScamoraRadius.card,
                  border: Border.all(
                    color: ScamoraColors.neonCyan.withValues(alpha: 0.4),
                  ),
                  boxShadow: ScamoraShadows.cyanGlow,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'LEGAL AWARENESS HUB',
                      style: ScamoraTypography.labelMedium.copyWith(
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: ScamoraSpacing.sm),
                    Text(
                      'Welcome to Scamora',
                      style: ScamoraTypography.headlineLarge,
                    ),
                    const SizedBox(height: ScamoraSpacing.xs),
                    Text(
                      'Signed in as $userEmail',
                      style: ScamoraTypography.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
