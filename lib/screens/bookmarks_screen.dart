import 'package:material_ui/material_ui.dart';
import '../context/bookmarks_context.dart';
import '../theme/theme.dart';

/// BookmarksScreen displaying saved scam categories, safety tips,
/// and educational articles.
class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({
    super.key,
    required this.bookmarksContext,
  });

  final BookmarksContext bookmarksContext;

  Color _colorForType(BookmarkType type) {
    switch (type) {
      case BookmarkType.category:
        return ScamoraColors.neonCyan;
      case BookmarkType.tip:
        return ScamoraColors.warningYellow;
      case BookmarkType.article:
        return ScamoraColors.emeraldGreen;
    }
  }

  IconData _iconForType(BookmarkType type) {
    switch (type) {
      case BookmarkType.category:
        return Icons.shield_outlined;
      case BookmarkType.tip:
        return Icons.lightbulb_outline_rounded;
      case BookmarkType.article:
        return Icons.article_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('Saved Bookmarks'),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: bookmarksContext,
          builder: (context, _) {
            final items = bookmarksContext.items;
            if (items.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(ScamoraSpacing.xl),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(ScamoraSpacing.lg),
                        decoration: BoxDecoration(
                          color: ScamoraColors.deepNavy,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: ScamoraColors.neonCyan.withValues(alpha: 0.4),
                          ),
                        ),
                        child: const Icon(
                          Icons.bookmark_border_rounded,
                          size: 42,
                          color: ScamoraColors.neonCyan,
                        ),
                      ),
                      const SizedBox(height: ScamoraSpacing.md),
                      Text(
                        'No Bookmarks Yet',
                        style: ScamoraTypography.headlineMedium,
                      ),
                      const SizedBox(height: ScamoraSpacing.xs),
                      Text(
                        'Save scam categories, daily safety tips, or educational articles for quick offline reference.',
                        textAlign: TextAlign.center,
                        style: ScamoraTypography.bodyMedium,
                      ),
                    ],
                  ),
                ),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(ScamoraSpacing.lg),
              itemCount: items.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: ScamoraSpacing.sm + 4),
              itemBuilder: (context, index) {
                final item = items[index];
                final accentColor = _colorForType(item.type);

                return Container(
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
                        padding: const EdgeInsets.all(ScamoraSpacing.sm),
                        decoration: BoxDecoration(
                          color: accentColor.withValues(alpha: 0.14),
                          borderRadius: ScamoraRadius.button,
                        ),
                        child: Icon(
                          _iconForType(item.type),
                          color: accentColor,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: ScamoraSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.type.label.toUpperCase(),
                              style: ScamoraTypography.labelMedium.copyWith(
                                fontSize: 10,
                                color: accentColor,
                                letterSpacing: 1.0,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.title,
                              style: ScamoraTypography.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.subtitle,
                              style: ScamoraTypography.bodySmall.copyWith(
                                color: ScamoraColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Remove bookmark',
                        icon: const Icon(
                          Icons.bookmark_remove_outlined,
                          color: ScamoraColors.dangerRed,
                        ),
                        onPressed: () =>
                            bookmarksContext.removeBookmark(item.id),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
