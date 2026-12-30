import 'package:material_ui/material_ui.dart';
import '../data/quiz_questions.dart';
import '../theme/theme.dart';
import '../widgets/scamora_primary_button.dart';

/// Interactive scam awareness quiz screen with explanations, score tracking,
/// progress indicator, and final result view with retry.
class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    this.questions = quizQuestions,
  });

  final List<QuizQuestion> questions;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOptionIndex;
  bool _showResults = false;

  void _selectOption(int index) {
    if (_selectedOptionIndex != null) return;
    final currentQuestion = widget.questions[_currentIndex];
    setState(() {
      _selectedOptionIndex = index;
      if (index == currentQuestion.correctIndex) {
        _score++;
      }
    });
  }

  void _handleNext() {
    if (_currentIndex + 1 < widget.questions.length) {
      setState(() {
        _currentIndex++;
        _selectedOptionIndex = null;
      });
    } else {
      setState(() {
        _showResults = true;
      });
    }
  }

  void _retryQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedOptionIndex = null;
      _showResults = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('Scam Awareness Quiz'),
      ),
      body: SafeArea(
        child: _showResults ? _buildResultView() : _buildQuestionView(),
      ),
    );
  }

  Widget _buildQuestionView() {
    final total = widget.questions.length;
    final question = widget.questions[_currentIndex];
    final hasAnswered = _selectedOptionIndex != null;
    final isLast = _currentIndex + 1 == total;
    final progress = (_currentIndex + 1) / total;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(ScamoraSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Progress header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question ${_currentIndex + 1} of $total',
                style: ScamoraTypography.labelLarge.copyWith(
                  color: ScamoraColors.skyBlue,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: ScamoraSpacing.sm + 4,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: ScamoraColors.deepNavy,
                  borderRadius: ScamoraRadius.pill,
                  border: Border.all(
                    color: ScamoraColors.neonCyan.withValues(alpha: 0.45),
                  ),
                ),
                child: Text(
                  question.topic,
                  style: ScamoraTypography.labelMedium.copyWith(
                    color: ScamoraColors.neonCyan,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: ScamoraSpacing.sm),
          ClipRRect(
            borderRadius: ScamoraRadius.pill,
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: ScamoraColors.deepNavy,
              valueColor: const AlwaysStoppedAnimation<Color>(
                ScamoraColors.neonCyan,
              ),
            ),
          ),
          const SizedBox(height: ScamoraSpacing.lg),

          // Question card
          Container(
            padding: const EdgeInsets.all(ScamoraSpacing.lg),
            decoration: BoxDecoration(
              color: ScamoraColors.deepNavy,
              borderRadius: ScamoraRadius.card,
              border: Border.all(color: ScamoraColors.borderSubtle),
              boxShadow: ScamoraShadows.sm,
            ),
            child: Text(
              question.question,
              style: ScamoraTypography.titleLarge,
            ),
          ),
          const SizedBox(height: ScamoraSpacing.lg),

          // Multiple-choice options
          for (var i = 0; i < question.options.length; i++) ...[
            _OptionTile(
              label: question.options[i],
              optionLetter: String.fromCharCode(65 + i),
              isSelected: _selectedOptionIndex == i,
              isCorrect: i == question.correctIndex,
              hasAnswered: hasAnswered,
              onTap: () => _selectOption(i),
            ),
            if (i < question.options.length - 1)
              const SizedBox(height: ScamoraSpacing.sm + 2),
          ],

          // Explanation banner after answering
          if (hasAnswered) ...[
            const SizedBox(height: ScamoraSpacing.lg),
            _ExplanationCard(
              isCorrect: _selectedOptionIndex == question.correctIndex,
              explanation: question.explanation,
            ),
            const SizedBox(height: ScamoraSpacing.lg),
            ScamoraPrimaryButton(
              label: isLast ? 'See Results' : 'Next Question',
              onPressed: _handleNext,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildResultView() {
    final total = widget.questions.length;
    final percentage = ((_score / total) * 100).round();
    final passed = percentage >= 70;
    final accentColor =
        passed ? ScamoraColors.emeraldGreen : ScamoraColors.warningYellow;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(ScamoraSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(ScamoraSpacing.xl),
            decoration: BoxDecoration(
              color: ScamoraColors.deepNavy,
              borderRadius: ScamoraRadius.card,
              border: Border.all(color: accentColor.withValues(alpha: 0.6)),
              boxShadow: ScamoraShadows.md,
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(ScamoraSpacing.md),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    passed
                        ? Icons.verified_user_outlined
                        : Icons.school_outlined,
                    color: accentColor,
                    size: 48,
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.md),
                Text(
                  passed ? 'Cyber Aware!' : 'Keep Practicing!',
                  style: ScamoraTypography.headlineLarge.copyWith(
                    color: accentColor,
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.sm),
                Text(
                  'You scored $_score out of $total ($percentage%)',
                  style: ScamoraTypography.titleLarge,
                ),
                const SizedBox(height: ScamoraSpacing.sm),
                Text(
                  passed
                      ? 'Great job recognizing scam tactics, OTP traps, and safe digital practices.'
                      : 'Review the scam categories and rights guide, then try again to sharpen your defenses.',
                  textAlign: TextAlign.center,
                  style: ScamoraTypography.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: ScamoraSpacing.xl),
          ScamoraPrimaryButton(
            label: 'Retry Quiz',
            onPressed: _retryQuiz,
          ),
          const SizedBox(height: ScamoraSpacing.md),
          OutlinedButton(
            onPressed: () => Navigator.of(context).maybePop(),
            child: const Text('Back to Dashboard'),
          ),
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.optionLetter,
    required this.isSelected,
    required this.isCorrect,
    required this.hasAnswered,
    required this.onTap,
  });

  final String label;
  final String optionLetter;
  final bool isSelected;
  final bool isCorrect;
  final bool hasAnswered;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color borderColor = ScamoraColors.borderSubtle;
    Color fillColor = ScamoraColors.deepNavy;
    Color badgeColor = ScamoraColors.skyBlue;

    if (hasAnswered) {
      if (isCorrect) {
        borderColor = ScamoraColors.emeraldGreen;
        fillColor = ScamoraColors.emeraldGreen.withValues(alpha: 0.12);
        badgeColor = ScamoraColors.emeraldGreen;
      } else if (isSelected) {
        borderColor = ScamoraColors.dangerRed;
        fillColor = ScamoraColors.dangerRed.withValues(alpha: 0.12);
        badgeColor = ScamoraColors.dangerRed;
      }
    }

    return InkWell(
      borderRadius: ScamoraRadius.card,
      onTap: hasAnswered ? null : onTap,
      child: Container(
        padding: const EdgeInsets.all(ScamoraSpacing.md),
        decoration: BoxDecoration(
          color: fillColor,
          borderRadius: ScamoraRadius.card,
          border: Border.all(color: borderColor, width: 1.2),
        ),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: badgeColor.withValues(alpha: 0.16),
                shape: BoxShape.circle,
                border: Border.all(color: badgeColor),
              ),
              child: Text(
                optionLetter,
                style: ScamoraTypography.labelMedium.copyWith(
                  color: badgeColor,
                ),
              ),
            ),
            const SizedBox(width: ScamoraSpacing.md),
            Expanded(
              child: Text(
                label,
                style: ScamoraTypography.bodyLarge,
              ),
            ),
            if (hasAnswered && isCorrect)
              const Icon(
                Icons.check_circle_rounded,
                color: ScamoraColors.emeraldGreen,
              )
            else if (hasAnswered && isSelected)
              const Icon(
                Icons.cancel_rounded,
                color: ScamoraColors.dangerRed,
              ),
          ],
        ),
      ),
    );
  }
}

class _ExplanationCard extends StatelessWidget {
  const _ExplanationCard({
    required this.isCorrect,
    required this.explanation,
  });

  final bool isCorrect;
  final String explanation;

  @override
  Widget build(BuildContext context) {
    final color =
        isCorrect ? ScamoraColors.emeraldGreen : ScamoraColors.warningYellow;

    return Container(
      padding: const EdgeInsets.all(ScamoraSpacing.md),
      decoration: BoxDecoration(
        color: ScamoraColors.deepNavy,
        borderRadius: ScamoraRadius.card,
        border: Border.all(color: color.withValues(alpha: 0.65)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isCorrect
                    ? Icons.check_circle_outline_rounded
                    : Icons.info_outline_rounded,
                color: color,
                size: 20,
              ),
              const SizedBox(width: ScamoraSpacing.sm),
              Text(
                isCorrect ? 'Correct Answer' : 'Explanation',
                style: ScamoraTypography.titleMedium.copyWith(color: color),
              ),
            ],
          ),
          const SizedBox(height: ScamoraSpacing.xs),
          Text(
            explanation,
            style: ScamoraTypography.bodyMedium.copyWith(
              color: ScamoraColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
