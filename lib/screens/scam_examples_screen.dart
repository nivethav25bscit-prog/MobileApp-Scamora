import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';

class _ScamExample {
  const _ScamExample({
    required this.category,
    required this.title,
    required this.icon,
    required this.accentColor,
    required this.sampleMessage,
    required this.warningSigns,
    required this.safeAction,
  });

  final String category;
  final String title;
  final IconData icon;
  final Color accentColor;
  final String sampleMessage;
  final List<String> warningSigns;
  final String safeAction;
}

/// Educational screen presenting realistic scam examples and their warning signs.
class ScamExamplesScreen extends StatelessWidget {
  const ScamExamplesScreen({super.key});

  static const List<_ScamExample> _examples = [
    _ScamExample(
      category: 'Fraudulent Message',
      title: 'Urgent Bank KYC Suspension SMS',
      icon: Icons.sms_failed_outlined,
      accentColor: ScamoraColors.dangerRed,
      sampleMessage:
          '"URGENT: Your SBI/HDFC account will be blocked in 2 hours due to incomplete KYC. Update immediately at http://kyc-bank-verify.xyz or call 98XXXXXX10."',
      warningSigns: [
        'Artificial 2-hour urgency designed to make you panic and act fast.',
        'Unofficial lookalike domain (.xyz) instead of your bank’s verified domain.',
        'Personal mobile number listed for customer support.',
      ],
      safeAction:
          'Never tap SMS links. Open your bank’s official app directly or call the helpline on the back of your card.',
    ),
    _ScamExample(
      category: 'Fake Job Offer',
      title: 'High-Pay Telegram Task Offer',
      icon: Icons.work_off_outlined,
      accentColor: ScamoraColors.warningYellow,
      sampleMessage:
          '"Work from home! Earn ₹3,500–₹6,000 daily by liking YouTube videos & rating hotels. Zero experience needed. Pay ₹1,000 refundable registration fee to start."',
      warningSigns: [
        'Unrealistic daily pay for simple tasks with no interview.',
        'Upfront "registration" or "task activation" fee required before earning.',
        'Recruitment conducted solely via Telegram or WhatsApp.',
      ],
      safeAction:
          'Legitimate employers never charge candidates to work. Verify roles on the company’s official careers page.',
    ),
    _ScamExample(
      category: 'Suspicious Link',
      title: 'Parcel Redelivery Fee Phishing',
      icon: Icons.link_off_rounded,
      accentColor: ScamoraColors.neonCyan,
      sampleMessage:
          '"Your parcel #IN4829 could not be delivered due to an incomplete address. Pay ₹15 redelivery charge at https://indpost-track-help.com/pay within 24 hrs."',
      warningSigns: [
        'Misspelled or extra-word domain imitating a national courier service.',
        'Requests full debit/credit card and OTP details for a tiny ₹15 fee.',
        'No verifiable tracking history on the official courier website.',
      ],
      safeAction:
          'Check tracking numbers only on the official courier website or app you originally ordered from.',
    ),
    _ScamExample(
      category: 'Payment Request',
      title: 'UPI Collect / QR Code Refund Trap',
      icon: Icons.qr_code_2_rounded,
      accentColor: ScamoraColors.skyBlue,
      sampleMessage:
          '"I am sending your ₹2,500 marketplace advance now. Please open your UPI app, accept the Collect Request / scan this QR code, and enter your UPI PIN to receive the money."',
      warningSigns: [
        'Claims you must enter your UPI PIN or scan a QR code to receive money.',
        'Uses a "Collect Request" (which debits your account) disguised as a payout.',
        'Pressures you to approve before the request expires.',
      ],
      safeAction:
          'Decline immediately. A UPI PIN is only required to send money—never to receive funds or refunds.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('Real-Life Scam Examples'),
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(ScamoraSpacing.lg),
          itemCount: _examples.length + 1,
          separatorBuilder: (_, _) => const SizedBox(height: ScamoraSpacing.md),
          itemBuilder: (context, index) {
            if (index == 0) {
              return Container(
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
                    Text(
                      'SPOT THE RED FLAGS',
                      style: ScamoraTypography.labelMedium.copyWith(
                        letterSpacing: 1.4,
                        color: ScamoraColors.neonCyan,
                      ),
                    ),
                    const SizedBox(height: ScamoraSpacing.xs),
                    Text(
                      'Learn From Realistic Scenarios',
                      style: ScamoraTypography.headlineMedium,
                    ),
                    const SizedBox(height: ScamoraSpacing.xs),
                    Text(
                      'Review how scammers phrase messages, fake offers, links, and payment requests—and the warning signs that expose them.',
                      style: ScamoraTypography.bodyMedium,
                    ),
                  ],
                ),
              );
            }

            return _ExampleCard(example: _examples[index - 1]);
          },
        ),
      ),
    );
  }
}

class _ExampleCard extends StatelessWidget {
  const _ExampleCard({required this.example});

  final _ScamExample example;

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
                  color: example.accentColor.withValues(alpha: 0.14),
                  borderRadius: ScamoraRadius.button,
                ),
                child: Icon(
                  example.icon,
                  color: example.accentColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: ScamoraSpacing.sm + 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      example.category.toUpperCase(),
                      style: ScamoraTypography.labelMedium.copyWith(
                        color: example.accentColor,
                        letterSpacing: 1.0,
                      ),
                    ),
                    Text(
                      example.title,
                      style: ScamoraTypography.titleMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: ScamoraSpacing.md),

          // Sample fraudulent message box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(ScamoraSpacing.md),
            decoration: BoxDecoration(
              color: ScamoraColors.midnightBlack,
              borderRadius: ScamoraRadius.button,
              border: Border.all(
                color: example.accentColor.withValues(alpha: 0.45),
              ),
            ),
            child: Text(
              example.sampleMessage,
              style: ScamoraTypography.bodyMedium.copyWith(
                color: ScamoraColors.white,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          const SizedBox(height: ScamoraSpacing.md),

          // Warning signs
          Text(
            'Warning Signs',
            style: ScamoraTypography.labelLarge.copyWith(
              color: ScamoraColors.warningYellow,
            ),
          ),
          const SizedBox(height: ScamoraSpacing.xs),
          for (final sign in example.warningSigns) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '•',
                  style: TextStyle(
                    color: ScamoraColors.warningYellow,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: ScamoraSpacing.sm),
                Expanded(
                  child: Text(
                    sign,
                    style: ScamoraTypography.bodySmall.copyWith(
                      color: ScamoraColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
          ],
          const SizedBox(height: ScamoraSpacing.sm),

          // Safe action
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.verified_user_outlined,
                color: ScamoraColors.emeraldGreen,
                size: 18,
              ),
              const SizedBox(width: ScamoraSpacing.sm),
              Expanded(
                child: Text(
                  example.safeAction,
                  style: ScamoraTypography.bodySmall.copyWith(
                    color: ScamoraColors.emeraldGreen,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
