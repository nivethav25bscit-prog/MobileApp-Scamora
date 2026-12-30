import 'package:material_ui/material_ui.dart';
import '../data/scam_categories.dart';
import '../theme/theme.dart';

/// Detail screen for a selected ScamCategory.
class ScamCategoryDetailScreen extends StatelessWidget {
  const ScamCategoryDetailScreen({
    super.key,
    required this.category,
  });

  final ScamCategory category;

  @override
  Widget build(BuildContext context) {
    final accentColor = category.warningLevel.color;

    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: Text(category.title),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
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
                    color: accentColor.withValues(alpha: 0.5),
                  ),
                  boxShadow: ScamoraShadows.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(ScamoraSpacing.md),
                          decoration: BoxDecoration(
                            color: accentColor.withValues(alpha: 0.14),
                            borderRadius: ScamoraRadius.button,
                          ),
                          child: Icon(
                            category.icon,
                            color: accentColor,
                            size: 32,
                          ),
                        ),
                        const SizedBox(width: ScamoraSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                category.title,
                                style: ScamoraTypography.headlineMedium,
                              ),
                              const SizedBox(height: ScamoraSpacing.xs),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: ScamoraSpacing.sm,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: accentColor.withValues(alpha: 0.14),
                                  borderRadius: ScamoraRadius.pill,
                                  border: Border.all(
                                    color: accentColor.withValues(alpha: 0.6),
                                  ),
                                ),
                                child: Text(
                                  '${category.warningLevel.label} Warning Level',
                                  style: ScamoraTypography.labelMedium.copyWith(
                                    color: accentColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: ScamoraSpacing.lg),
                    Text(
                      'Overview',
                      style: ScamoraTypography.titleMedium.copyWith(
                        color: ScamoraColors.skyBlue,
                      ),
                    ),
                    const SizedBox(height: ScamoraSpacing.xs),
                    Text(
                      category.description,
                      style: ScamoraTypography.bodyLarge,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              Container(
                padding: const EdgeInsets.all(ScamoraSpacing.lg),
                decoration: BoxDecoration(
                  color: ScamoraColors.deepNavy,
                  borderRadius: ScamoraRadius.card,
                  border: Border.all(color: ScamoraColors.borderSubtle),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Immediate Protection Checklist',
                      style: ScamoraTypography.titleLarge,
                    ),
                    const SizedBox(height: ScamoraSpacing.md),
                    const _ChecklistRow(
                      text: 'Verify sender identity through official channels before acting.',
                    ),
                    const SizedBox(height: ScamoraSpacing.sm),
                    const _ChecklistRow(
                      text: 'Never share OTPs, PINs, or remote screen-sharing access.',
                    ),
                    const SizedBox(height: ScamoraSpacing.sm),
                    const _ChecklistRow(
                      text: 'Preserve screenshots and report suspicious activity promptly.',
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

class _ChecklistRow extends StatelessWidget {
  const _ChecklistRow({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.check_circle_outline_rounded,
          color: ScamoraColors.emeraldGreen,
          size: 20,
        ),
        const SizedBox(width: ScamoraSpacing.sm),
        Expanded(
          child: Text(
            text,
            style: ScamoraTypography.bodyMedium.copyWith(
              color: ScamoraColors.white,
            ),
          ),
        ),
      ],
    );
  }
}
