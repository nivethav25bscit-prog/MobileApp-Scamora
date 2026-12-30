import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';

class _EmergencyScenario {
  const _EmergencyScenario({
    required this.title,
    required this.icon,
    required this.accentColor,
    required this.steps,
  });

  final String title;
  final IconData icon;
  final Color accentColor;
  final List<String> steps;
}

/// EmergencyScreen providing immediate instructions for financial fraud,
/// account compromise, identity theft, and India's 1930 cybercrime helpline.
class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  static const List<_EmergencyScenario> _scenarios = [
    _EmergencyScenario(
      title: 'Suspected Financial Fraud',
      icon: Icons.account_balance_wallet_outlined,
      accentColor: ScamoraColors.dangerRed,
      steps: [
        'Call 1930 immediately (Golden Hour reporting helps freeze fraudulent fund transfers).',
        'Contact your bank’s 24/7 fraud helpline to block debit/credit cards, UPI IDs, and net banking.',
        'Save transaction IDs, UTR numbers, bank SMS alerts, and screenshots.',
      ],
    ),
    _EmergencyScenario(
      title: 'Account Compromise',
      icon: Icons.lock_reset_rounded,
      accentColor: ScamoraColors.warningYellow,
      steps: [
        'Change passwords immediately from a clean, trusted device.',
        'Log out of all active sessions and enable Two-Factor Authentication (2FA).',
        'Uninstall any remote screen-sharing apps (AnyDesk, TeamViewer) and revoke suspicious permissions.',
      ],
    ),
    _EmergencyScenario(
      title: 'Identity Theft',
      icon: Icons.badge_outlined,
      accentColor: ScamoraColors.skyBlue,
      steps: [
        'If your mobile signal drops unexpectedly (possible SIM swap), contact your telecom provider and bank at once.',
        'Lock Aadhaar biometrics via the official UIDAI portal/mAadhaar app if ID misuse is suspected.',
        'Check your credit report for unauthorized loans and file a formal cybercrime complaint.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('Emergency Assistance'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(ScamoraSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // India Cybercrime Helpline 1930 & Portal card
              Container(
                padding: const EdgeInsets.all(ScamoraSpacing.lg),
                decoration: BoxDecoration(
                  color: ScamoraColors.deepNavy,
                  borderRadius: ScamoraRadius.card,
                  border: Border.all(color: ScamoraColors.dangerRed, width: 1.5),
                  boxShadow: ScamoraShadows.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(ScamoraSpacing.sm + 2),
                          decoration: BoxDecoration(
                            color: ScamoraColors.dangerRed.withValues(alpha: 0.16),
                            borderRadius: ScamoraRadius.button,
                          ),
                          child: const Icon(
                            Icons.emergency_outlined,
                            color: ScamoraColors.dangerRed,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: ScamoraSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'INDIA CYBERCRIME HELPLINE',
                                style: ScamoraTypography.labelMedium.copyWith(
                                  color: ScamoraColors.dangerRed,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              Text(
                                'Dial 1930 Immediately',
                                style: ScamoraTypography.headlineMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: ScamoraSpacing.md),
                    Text(
                      'Official Reporting Portal: https://cybercrime.gov.in',
                      style: ScamoraTypography.titleMedium.copyWith(
                        color: ScamoraColors.neonCyan,
                      ),
                    ),
                    const SizedBox(height: ScamoraSpacing.xs),
                    Text(
                      'Act within the first few hours of a scam to maximize the chance of blocking stolen funds. Keep transaction IDs, screenshots, and caller details ready.',
                      style: ScamoraTypography.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: ScamoraSpacing.lg),

              for (var i = 0; i < _scenarios.length; i++) ...[
                _ScenarioCard(scenario: _scenarios[i]),
                if (i < _scenarios.length - 1)
                  const SizedBox(height: ScamoraSpacing.md),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ScenarioCard extends StatelessWidget {
  const _ScenarioCard({required this.scenario});

  final _EmergencyScenario scenario;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(ScamoraSpacing.md),
      decoration: BoxDecoration(
        color: ScamoraColors.deepNavy,
        borderRadius: ScamoraRadius.card,
        border: Border.all(color: ScamoraColors.borderSubtle),
        boxShadow: ScamoraShadows.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(ScamoraSpacing.sm),
                decoration: BoxDecoration(
                  color: scenario.accentColor.withValues(alpha: 0.14),
                  borderRadius: ScamoraRadius.button,
                ),
                child: Icon(
                  scenario.icon,
                  color: scenario.accentColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: ScamoraSpacing.sm + 4),
              Expanded(
                child: Text(
                  scenario.title,
                  style: ScamoraTypography.titleMedium.copyWith(
                    color: scenario.accentColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: ScamoraSpacing.md),
          for (var i = 0; i < scenario.steps.length; i++) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${i + 1}.',
                  style: ScamoraTypography.titleMedium.copyWith(
                    color: scenario.accentColor,
                  ),
                ),
                const SizedBox(width: ScamoraSpacing.sm),
                Expanded(
                  child: Text(
                    scenario.steps[i],
                    style: ScamoraTypography.bodyMedium.copyWith(
                      color: ScamoraColors.white,
                    ),
                  ),
                ),
              ],
            ),
            if (i < scenario.steps.length - 1)
              const SizedBox(height: ScamoraSpacing.sm),
          ],
        ],
      ),
    );
  }
}
