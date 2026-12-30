import 'package:material_ui/material_ui.dart';
import '../context/bookmarks_context.dart';
import '../data/scam_categories.dart';
import '../theme/theme.dart';

/// Dynamic ScamDetailsScreen showing meaning, how it works, warning signs,
/// prevention methods, and a practical example for the selected ScamCategory.
class ScamDetailsScreen extends StatelessWidget {
  const ScamDetailsScreen({
    super.key,
    required this.category,
    this.bookmarksContext,
  });

  final ScamCategory category;
  final BookmarksContext? bookmarksContext;

  @override
  Widget build(BuildContext context) {
    final accentColor = category.warningLevel.color;
    final bookmarkId = 'category_${category.id}';

    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: Text(category.title),
        actions: [
          if (bookmarksContext != null)
            ListenableBuilder(
              listenable: bookmarksContext!,
              builder: (context, _) {
                final saved = bookmarksContext!.isBookmarked(bookmarkId);
                return IconButton(
                  tooltip: saved ? 'Remove bookmark' : 'Bookmark category',
                  icon: Icon(
                    saved
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: saved
                        ? ScamoraColors.neonCyan
                        : ScamoraColors.skyBlue,
                  ),
                  onPressed: () {
                    bookmarksContext!.toggleBookmark(
                      BookmarkItem(
                        id: bookmarkId,
                        type: BookmarkType.category,
                        title: category.title,
                        subtitle: category.description,
                      ),
                    );
                  },
                );
              },
            ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(ScamoraSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header card
              Container(
                padding: const EdgeInsets.all(ScamoraSpacing.lg),
                decoration: BoxDecoration(
                  color: ScamoraColors.deepNavy,
                  borderRadius: ScamoraRadius.card,
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.55),
                  ),
                  boxShadow: ScamoraShadows.md,
                ),
                child: Row(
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
              ),
              const SizedBox(height: ScamoraSpacing.lg),

              // Meaning
              _DetailSectionCard(
                title: 'Meaning',
                icon: Icons.info_outline_rounded,
                accentColor: ScamoraColors.neonCyan,
                child: Text(
                  category.meaning,
                  style: ScamoraTypography.bodyLarge,
                ),
              ),
              const SizedBox(height: ScamoraSpacing.md),

              // How It Works
              _DetailSectionCard(
                title: 'How It Works',
                icon: Icons.alt_route_rounded,
                accentColor: ScamoraColors.skyBlue,
                child: _BulletList(
                  items: category.howItWorks,
                  bulletColor: ScamoraColors.skyBlue,
                  numbered: true,
                ),
              ),
              const SizedBox(height: ScamoraSpacing.md),

              // Common Warning Signs
              _DetailSectionCard(
                title: 'Common Warning Signs',
                icon: Icons.warning_amber_rounded,
                accentColor: ScamoraColors.warningYellow,
                child: _BulletList(
                  items: category.warningSigns,
                  bulletColor: ScamoraColors.warningYellow,
                ),
              ),
              const SizedBox(height: ScamoraSpacing.md),

              // Prevention Methods
              _DetailSectionCard(
                title: 'Prevention Methods',
                icon: Icons.verified_user_outlined,
                accentColor: ScamoraColors.emeraldGreen,
                child: _BulletList(
                  items: category.preventionMethods,
                  bulletColor: ScamoraColors.emeraldGreen,
                ),
              ),
              const SizedBox(height: ScamoraSpacing.md),

              // Practical Example
              _DetailSectionCard(
                title: 'Practical Example',
                icon: Icons.menu_book_outlined,
                accentColor: ScamoraColors.electricBlue,
                child: Text(
                  category.practicalExample,
                  style: ScamoraTypography.bodyMedium.copyWith(
                    color: ScamoraColors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailSectionCard extends StatelessWidget {
  const _DetailSectionCard({
    required this.title,
    required this.icon,
    required this.accentColor,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Color accentColor;
  final Widget child;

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
              Icon(icon, color: accentColor, size: 20),
              const SizedBox(width: ScamoraSpacing.sm),
              Text(
                title,
                style: ScamoraTypography.titleMedium.copyWith(
                  color: accentColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: ScamoraSpacing.sm),
          child,
        ],
      ),
    );
  }
}

class _BulletList extends StatelessWidget {
  const _BulletList({
    required this.items,
    required this.bulletColor,
    this.numbered = false,
  });

  final List<String> items;
  final Color bulletColor;
  final bool numbered;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < items.length; i++) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                numbered ? '${i + 1}.' : '•',
                style: ScamoraTypography.titleMedium.copyWith(
                  color: bulletColor,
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
    );
  }
}
