import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';
import 'login_screen.dart';

/// Futuristic dark WelcomeScreen for Scamora.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    this.onLoginPressed,
    this.onRegisterPressed,
  });

  final VoidCallback? onLoginPressed;
  final VoidCallback? onRegisterPressed;

  void _showPlaceholderAction(BuildContext context, String actionName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: ScamoraColors.deepNavy,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: ScamoraRadius.button,
          side: const BorderSide(color: ScamoraColors.neonCyan, width: 1),
        ),
        content: Text(
          '$actionName screen coming soon',
          style: ScamoraTypography.bodyMedium.copyWith(
            color: ScamoraColors.white,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      body: Stack(
        children: [
          // Subtle futuristic background radial accents
          Positioned(
            top: -120,
            left: -80,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    ScamoraColors.electricBlue.withValues(alpha: 0.22),
                    ScamoraColors.midnightBlack.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -140,
            right: -90,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    ScamoraColors.emeraldGreen.withValues(alpha: 0.16),
                    ScamoraColors.midnightBlack.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ScamoraSpacing.lg,
                    vertical: ScamoraSpacing.lg,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - ScamoraSpacing.lg * 2,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Top status pill
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: ScamoraSpacing.md,
                            vertical: ScamoraSpacing.xs + 2,
                          ),
                          decoration: BoxDecoration(
                            color: ScamoraColors.deepNavy,
                            borderRadius: ScamoraRadius.pill,
                            border: Border.all(
                              color: ScamoraColors.neonCyan.withValues(alpha: 0.4),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: ScamoraColors.emeraldGreen,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: ScamoraSpacing.sm),
                              Text(
                                'LEGAL AWARENESS & CYBER DEFENSE',
                                style: ScamoraTypography.labelMedium.copyWith(
                                  letterSpacing: 1.2,
                                  color: ScamoraColors.skyBlue,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: ScamoraSpacing.xl),

                        // Cybersecurity illustration
                        const _CyberShieldIllustration(),

                        const SizedBox(height: ScamoraSpacing.xl),

                        // Brand title & tagline
                        Column(
                          children: [
                            ShaderMask(
                              shaderCallback: (bounds) => const LinearGradient(
                                colors: [
                                  ScamoraColors.white,
                                  ScamoraColors.neonCyan,
                                  ScamoraColors.emeraldGreen,
                                ],
                              ).createShader(bounds),
                              child: Text(
                                'SCAMORA',
                                textAlign: TextAlign.center,
                                style: ScamoraTypography.displayLarge.copyWith(
                                  fontSize: 40,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 6.0,
                                  color: ScamoraColors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: ScamoraSpacing.sm),
                            Text(
                              'Stay Alert. Stay Safe. Stop Scams.',
                              textAlign: TextAlign.center,
                              style: ScamoraTypography.titleLarge.copyWith(
                                color: ScamoraColors.skyBlue,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.4,
                              ),
                            ),
                            const SizedBox(height: ScamoraSpacing.md),
                            Text(
                              'Your structured guide to scam awareness, legal rights, responsibilities, and real-world protection.',
                              textAlign: TextAlign.center,
                              style: ScamoraTypography.bodyMedium.copyWith(
                                color: ScamoraColors.textSecondary,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: ScamoraSpacing.xl),

                        // Action buttons
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: ScamoraRadius.button,
                                boxShadow: ScamoraShadows.emeraldGlow,
                              ),
                              child: ElevatedButton(
                                onPressed:
                                    onLoginPressed ??
                                    () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (_) => const LoginScreen(),
                                        ),
                                      );
                                    },
                                child: const Text('Login'),
                              ),
                            ),
                            const SizedBox(height: ScamoraSpacing.md),
                            OutlinedButton(
                              onPressed:
                                  onRegisterPressed ??
                                  () => _showPlaceholderAction(context, 'Register'),
                              child: const Text('Register'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom-drawn futuristic cybersecurity shield illustration.
class _CyberShieldIllustration extends StatelessWidget {
  const _CyberShieldIllustration();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: 220,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: ScamoraColors.deepNavy.withValues(alpha: 0.7),
        border: Border.all(
          color: ScamoraColors.neonCyan.withValues(alpha: 0.3),
          width: 1.5,
        ),
        boxShadow: ScamoraShadows.cyanGlow,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(200, 200),
            painter: _CyberGridPainter(),
          ),
          Container(
            width: 108,
            height: 108,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  ScamoraColors.electricBlue.withValues(alpha: 0.35),
                  ScamoraColors.deepNavy,
                ],
              ),
              border: Border.all(
                color: ScamoraColors.neonCyan,
                width: 1.5,
              ),
            ),
            child: const Icon(
              Icons.verified_user_outlined,
              size: 54,
              color: ScamoraColors.emeraldGreen,
            ),
          ),
          Positioned(
            top: 24,
            right: 36,
            child: _NodeBadge(
              icon: Icons.lock_outline,
              color: ScamoraColors.neonCyan,
            ),
          ),
          Positioned(
            bottom: 28,
            left: 32,
            child: _NodeBadge(
              icon: Icons.gavel_outlined,
              color: ScamoraColors.warningYellow,
            ),
          ),
        ],
      ),
    );
  }
}

class _NodeBadge extends StatelessWidget {
  const _NodeBadge({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(ScamoraSpacing.sm),
      decoration: BoxDecoration(
        color: ScamoraColors.midnightBlack,
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: 0.8), width: 1.2),
        boxShadow: ScamoraShadows.sm,
      ),
      child: Icon(icon, size: 18, color: color),
    );
  }
}

class _CyberGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final outerRingPaint = Paint()
      ..color = ScamoraColors.electricBlue.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final innerRingPaint = Paint()
      ..color = ScamoraColors.neonCyan.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    canvas.drawCircle(center, size.width * 0.44, outerRingPaint);
    canvas.drawCircle(center, size.width * 0.34, innerRingPaint);

    // Draw subtle orbital tick marks
    final tickPaint = Paint()
      ..color = ScamoraColors.skyBlue.withValues(alpha: 0.5)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    const tickCount = 12;
    for (var i = 0; i < tickCount; i++) {
      final angle = (2 * math.pi / tickCount) * i;
      final r1 = size.width * 0.41;
      final r2 = size.width * 0.46;
      final start = Offset(
        center.dx + r1 * math.cos(angle),
        center.dy + r1 * math.sin(angle),
      );
      final end = Offset(
        center.dx + r2 * math.cos(angle),
        center.dy + r2 * math.sin(angle),
      );
      canvas.drawLine(start, end, tickPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
