import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';
import '../widgets/scamora_primary_button.dart';

/// Rule-based risk indicator found in a pasted message or link.
class RiskIndicator {
  const RiskIndicator({
    required this.title,
    required this.detail,
    required this.severityColor,
  });

  final String title;
  final String detail;
  final Color severityColor;
}

/// Result of rule-based suspicious message analysis.
class MessageAnalysisResult {
  const MessageAnalysisResult({
    required this.riskLabel,
    required this.riskColor,
    required this.indicators,
  });

  final String riskLabel;
  final Color riskColor;
  final List<RiskIndicator> indicators;
}

/// Rule-based analyzer for suspicious SMS messages, emails, or links.
MessageAnalysisResult analyzeSuspiciousMessage(String input) {
  final text = input.trim();
  final lower = text.toLowerCase();
  final indicators = <RiskIndicator>[];

  if (RegExp(
    r'\b(urgent|immediately|2 hours|24 hours|blocked|suspended|deactivated|expire|last warning)\b',
  ).hasMatch(lower)) {
    indicators.add(
      const RiskIndicator(
        title: 'Urgency or Account Threat',
        detail:
            'Uses pressure tactics or threatens account suspension to force quick action.',
        severityColor: ScamoraColors.warningYellow,
      ),
    );
  }

  if (RegExp(
    r'(http://|bit\.ly|tinyurl\.com|\.xyz|\.top|\.tk|verify-|kyc-)',
  ).hasMatch(lower)) {
    indicators.add(
      const RiskIndicator(
        title: 'Suspicious or Unverified Link',
        detail:
            'Contains an unencrypted (http://), shortened, or lookalike URL pattern.',
        severityColor: ScamoraColors.dangerRed,
      ),
    );
  }

  if (RegExp(
    r'\b(otp|pin|cvv|password|kyc|upi pin|collect request|scan qr)\b',
  ).hasMatch(lower)) {
    indicators.add(
      const RiskIndicator(
        title: 'Sensitive Credential or Payment Request',
        detail:
            'Mentions OTPs, PINs, CVVs, KYC updates, or QR/collect requests.',
        severityColor: ScamoraColors.dangerRed,
      ),
    );
  }

  if (RegExp(
    r'\b(lottery|won|winner|prize|jackpot|registration fee|processing fee|guaranteed return|daily profit)\b',
  ).hasMatch(lower)) {
    indicators.add(
      const RiskIndicator(
        title: 'Upfront Fee or Unrealistic Reward',
        detail:
            'Promises prizes or guaranteed profits, or asks for an upfront fee.',
        severityColor: ScamoraColors.warningYellow,
      ),
    );
  }

  if (RegExp(
    r'\b(anydesk|teamviewer|quicksupport|screen share|remote access)\b',
  ).hasMatch(lower)) {
    indicators.add(
      const RiskIndicator(
        title: 'Remote Access App Request',
        detail:
            'Asks to install screen-sharing software, which can expose OTPs and banking apps.',
        severityColor: ScamoraColors.dangerRed,
      ),
    );
  }

  if (indicators.length >= 2 ||
      indicators.any((i) => i.severityColor == ScamoraColors.dangerRed)) {
    return MessageAnalysisResult(
      riskLabel: 'High Risk Indicators Found',
      riskColor: ScamoraColors.dangerRed,
      indicators: indicators,
    );
  }

  if (indicators.length == 1) {
    return MessageAnalysisResult(
      riskLabel: 'Moderate Caution Advised',
      riskColor: ScamoraColors.warningYellow,
      indicators: indicators,
    );
  }

  return const MessageAnalysisResult(
    riskLabel: 'No Common Rule Matches',
    riskColor: ScamoraColors.emeraldGreen,
    indicators: [],
  );
}

/// Screen allowing users to paste suspicious messages, emails, or links
/// for basic rule-based warning analysis.
class MessageCheckerScreen extends StatefulWidget {
  const MessageCheckerScreen({super.key});

  @override
  State<MessageCheckerScreen> createState() => _MessageCheckerScreenState();
}

class _MessageCheckerScreenState extends State<MessageCheckerScreen> {
  final TextEditingController _messageController = TextEditingController();
  MessageAnalysisResult? _result;
  String? _inputError;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _runAnalysis() {
    FocusScope.of(context).unfocus();
    final text = _messageController.text.trim();
    if (text.isEmpty) {
      setState(() {
        _inputError = 'Please paste an SMS, email, or link to analyze.';
        _result = null;
      });
      return;
    }

    setState(() {
      _inputError = null;
      _result = analyzeSuspiciousMessage(text);
    });
  }

  void _clearAll() {
    _messageController.clear();
    setState(() {
      _inputError = null;
      _result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: ScamoraColors.midnightBlack,
        appBar: AppBar(
          title: const Text('Suspicious Message Checker'),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(ScamoraSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Disclaimer banner
                Container(
                  padding: const EdgeInsets.all(ScamoraSpacing.md),
                  decoration: BoxDecoration(
                    color: ScamoraColors.deepNavy,
                    borderRadius: ScamoraRadius.card,
                    border: Border.all(
                      color: ScamoraColors.warningYellow.withValues(alpha: 0.6),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.info_outline_rounded,
                        color: ScamoraColors.warningYellow,
                      ),
                      const SizedBox(width: ScamoraSpacing.sm + 4),
                      Expanded(
                        child: Text(
                          'Rule-Based Check Only: This tool checks for common scam keywords and link patterns. Results cannot guarantee scam detection—always verify directly with official sources.',
                          style: ScamoraTypography.bodySmall.copyWith(
                            color: ScamoraColors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.lg),

                Text(
                  'Paste SMS, Email, or Link',
                  style: ScamoraTypography.labelLarge.copyWith(
                    color: ScamoraColors.skyBlue,
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.sm),
                TextField(
                  controller: _messageController,
                  maxLines: 5,
                  style: ScamoraTypography.bodyLarge,
                  decoration: InputDecoration(
                    hintText:
                        'Paste a suspicious message, job offer, email text, or URL here...',
                    errorText: _inputError,
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.md),

                Row(
                  children: [
                    Expanded(
                      child: ScamoraPrimaryButton(
                        label: 'Analyze Message',
                        onPressed: _runAnalysis,
                      ),
                    ),
                    if (_messageController.text.isNotEmpty ||
                        _result != null) ...[
                      const SizedBox(width: ScamoraSpacing.sm),
                      OutlinedButton(
                        onPressed: _clearAll,
                        child: const Text('Clear'),
                      ),
                    ],
                  ],
                ),

                if (_result != null) ...[
                  const SizedBox(height: ScamoraSpacing.xl),
                  _AnalysisResultCard(result: _result!),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AnalysisResultCard extends StatelessWidget {
  const _AnalysisResultCard({required this.result});

  final MessageAnalysisResult result;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(ScamoraSpacing.lg),
      decoration: BoxDecoration(
        color: ScamoraColors.deepNavy,
        borderRadius: ScamoraRadius.card,
        border: Border.all(color: result.riskColor.withValues(alpha: 0.7)),
        boxShadow: ScamoraShadows.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                result.indicators.isEmpty
                    ? Icons.verified_user_outlined
                    : Icons.warning_amber_rounded,
                color: result.riskColor,
              ),
              const SizedBox(width: ScamoraSpacing.sm),
              Expanded(
                child: Text(
                  result.riskLabel,
                  style: ScamoraTypography.titleLarge.copyWith(
                    color: result.riskColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: ScamoraSpacing.md),
          if (result.indicators.isEmpty)
            Text(
              'No common rule-based warning patterns were matched. However, new or subtle scams may still exist—never share OTPs, PINs, or money without independent verification.',
              style: ScamoraTypography.bodyMedium.copyWith(
                color: ScamoraColors.white,
              ),
            )
          else ...[
            Text(
              'Possible Risk Indicators',
              style: ScamoraTypography.labelLarge.copyWith(
                color: ScamoraColors.skyBlue,
              ),
            ),
            const SizedBox(height: ScamoraSpacing.sm),
            for (final indicator in result.indicators) ...[
              Container(
                margin: const EdgeInsets.only(bottom: ScamoraSpacing.sm),
                padding: const EdgeInsets.all(ScamoraSpacing.sm + 4),
                decoration: BoxDecoration(
                  color: ScamoraColors.midnightBlack,
                  borderRadius: ScamoraRadius.button,
                  border: Border.all(
                    color: indicator.severityColor.withValues(alpha: 0.45),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      indicator.title,
                      style: ScamoraTypography.titleMedium.copyWith(
                        color: indicator.severityColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      indicator.detail,
                      style: ScamoraTypography.bodySmall.copyWith(
                        color: ScamoraColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}
