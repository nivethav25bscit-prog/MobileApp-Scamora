import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';

/// Screen explaining users' digital safety rights, privacy responsibilities,
/// safe online practices, and steps to take when encountering scams.
class RightScreen extends StatelessWidget {
  const RightScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('Rights & Responsibilities'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(ScamoraSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Intro banner
              Container(
                padding: const EdgeInsets.all(ScamoraSpacing.lg),
                decoration: BoxDecoration(
                  color: ScamoraColors.deepNavy,
                  borderRadius: ScamoraRadius.card,
                  border: Border.all(
                    color: ScamoraColors.neonCyan.withValues(alpha: 0.45),
                  ),
                  boxShadow: ScamoraShadows.cyanGlow,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.gavel_outlined,
                          color: ScamoraColors.neonCyan,
                          size: 24,
                        ),
                        const SizedBox(width: ScamoraSpacing.sm),
                        Text(
                          'KNOW YOUR PROTECTIONS',
                          style: ScamoraTypography.labelMedium.copyWith(
                            letterSpacing: 1.4,
                            color: ScamoraColors.neonCyan,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: ScamoraSpacing.sm),
                    Text(
                      'Digital Safety Rights & Duties',
                      style: ScamoraTypography.headlineMedium,
                    ),
                    const SizedBox(height: ScamoraSpacing.xs),
                    Text(
                      'Clear, simple guidance on what protects you online and what you can do if a scam happens.',
                      style: ScamoraTypography.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: ScamoraSpacing.lg),

              // Section 1: Basic Digital Safety Rights
              const _RightsSectionCard(
                title: 'Basic Digital Safety Rights',
                icon: Icons.verified_user_outlined,
                accentColor: ScamoraColors.emeraldGreen,
                items: [
                  'Right to Data Privacy: Your personal details, IDs, and banking info cannot be collected or shared without your clear consent.',
                  'Right to Prompt Fraud Reporting: You can report cyber scams at any time through official helplines (1930) or cybercrime portals.',
                  'Right to Bank Protection: You can ask your bank to freeze compromised cards, UPI IDs, and accounts immediately upon noticing unauthorized activity.',
                  'Right to Transparent Information: Services must clearly state fees, refund terms, and how your data is used.',
                ],
              ),
              const SizedBox(height: ScamoraSpacing.md),

              // Section 2: Privacy Responsibilities
              const _RightsSectionCard(
                title: 'Privacy Responsibilities',
                icon: Icons.lock_outline_rounded,
                accentColor: ScamoraColors.skyBlue,
                items: [
                  'Protect Your Credentials: Never share passwords, PINs, CVVs, or OTPs with anyone, including callers claiming to be bank staff.',
                  'Limit Personal Sharing: Avoid posting sensitive ID numbers, home addresses, or travel plans publicly on social media.',
                  'Verify Before Uploading: Check that a website is official before submitting government IDs or financial documents.',
                  'Respect Others’ Privacy: Do not forward private photos, phone numbers, or unverified scam accusations without consent.',
                ],
              ),
              const SizedBox(height: ScamoraSpacing.md),

              // Section 3: Safe Online Practices
              const _RightsSectionCard(
                title: 'Safe Online Practices',
                icon: Icons.shield_outlined,
                accentColor: ScamoraColors.neonCyan,
                items: [
                  'Use Strong, Unique Passwords: Combine letters, numbers, and symbols, and enable two-factor authentication (2FA).',
                  'Inspect Links Carefully: Open your bank or shopping app directly instead of tapping links in unexpected SMS or emails.',
                  'Keep Devices Updated: Install official app and system updates to close security gaps.',
                  'Check Before You Pay: Confirm a UPI PIN is only ever entered to send money—never to receive a refund or prize.',
                ],
              ),
              const SizedBox(height: ScamoraSpacing.md),

              // Section 4: Steps When Encountering Scams
              const _RightsSectionCard(
                title: 'Steps When Encountering Scams',
                icon: Icons.report_problem_outlined,
                accentColor: ScamoraColors.warningYellow,
                numbered: true,
                items: [
                  'Stop All Contact: Hang up, close the chat, and do not send any further money or codes.',
                  'Secure Your Accounts: Call your bank immediately to block cards/UPI and change compromised passwords.',
                  'Save Evidence: Take screenshots of chats, payment receipts, transaction IDs, URLs, and caller numbers.',
                  'Report Officially: Call 1930 (or your local cybercrime helpline) and file a complaint at cybercrime.gov.in as soon as possible.',
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RightsSectionCard extends StatelessWidget {
  const _RightsSectionCard({
    required this.title,
    required this.icon,
    required this.accentColor,
    required this.items,
    this.numbered = false,
  });

  final String title;
  final IconData icon;
  final Color accentColor;
  final List<String> items;
  final bool numbered;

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
                  color: accentColor.withValues(alpha: 0.14),
                  borderRadius: ScamoraRadius.button,
                ),
                child: Icon(icon, color: accentColor, size: 20),
              ),
              const SizedBox(width: ScamoraSpacing.sm + 4),
              Expanded(
                child: Text(
                  title,
                  style: ScamoraTypography.titleMedium.copyWith(
                    color: accentColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: ScamoraSpacing.md),
          for (var i = 0; i < items.length; i++) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  numbered ? '${i + 1}.' : '•',
                  style: ScamoraTypography.titleMedium.copyWith(
                    color: accentColor,
                  ),
                ),
                const SizedBox(width: ScamoraSpacing.sm),
                Expanded(
                  child: Text(
                    items[i],
                    style: ScamoraTypography.bodyMedium.copyWith(
                      color: ScamoraColors.white,
                    ),
                  ),
                ),
              ],
            ),
            if (i < items.length - 1) const SizedBox(height: ScamoraSpacing.sm),
          ],
        ],
      ),
    );
  }
}
