import 'package:material_ui/material_ui.dart';
import '../data/scam_categories.dart';
import '../theme/theme.dart';

/// Reusable card displaying a scam category with icon, warning badge, and description.
class ScamCategoryCard extends StatelessWidget {
  const ScamCategoryCard({
    super.key,
    required this.category,
    required this.onTap,
  });

  final ScamCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accentColor = category.warningLevel.color;

    return InkWell(
      borderRadius: ScamoraRadius.card,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(ScamoraSpacing.md),
        decoration: BoxDecoration(
          color: ScamoraColors.deepNavy,
          borderRadius: ScamoraRadius.card,
          border: Border.all(color: ScamoraColors.borderSubtle),
          boxShadow: ScamoraShadows.sm,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(ScamoraSpacing.sm + 4),
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.14),
                borderRadius: ScamoraRadius.button,
                border: Border.all(
                  color: accentColor.withValues(alpha: 0.35),
                ),
              ),
              child: Icon(
                category.icon,
                color: accentColor,
                size: 26,
              ),
            ),
            const SizedBox(width: ScamoraSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          category.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: ScamoraTypography.titleMedium,
                        ),
                      ),
                      const SizedBox(width: ScamoraSpacing.sm),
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
                          category.warningLevel.label,
                          style: ScamoraTypography.labelMedium.copyWith(
                            fontSize: 11,
                            color: accentColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: ScamoraSpacing.xs),
                  Text(
                    category.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: ScamoraTypography.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(width: ScamoraSpacing.xs),
            const Padding(
              padding: EdgeInsets.only(top: ScamoraSpacing.xs),
              child: Icon(
                Icons.chevron_right_rounded,
                color: ScamoraColors.skyBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
