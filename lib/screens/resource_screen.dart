import 'package:material_ui/material_ui.dart';
import '../context/bookmarks_context.dart';
import '../theme/theme.dart';

class _ResourceItem {
  const _ResourceItem({
    required this.title,
    required this.detail,
    this.tag,
  });

  final String title;
  final String detail;
  final String? tag;
}

class _ResourceSection {
  const _ResourceSection({
    required this.title,
    required this.icon,
    required this.accentColor,
    required this.items,
  });

  final String title;
  final IconData icon;
  final Color accentColor;
  final List<_ResourceItem> items;
}

/// ResourceScreen containing trusted cybersecurity awareness resources,
/// reporting information, safety guidelines, and useful official links.
class ResourceScreen extends StatelessWidget {
  const ResourceScreen({
    super.key,
    this.bookmarksContext,
  });

  final BookmarksContext? bookmarksContext;

  static const List<_ResourceSection> _sections = [
    _ResourceSection(
      title: 'Reporting Information',
      icon: Icons.support_agent_rounded,
      accentColor: ScamoraColors.dangerRed,
      items: [
        _ResourceItem(
          title: 'National Cybercrime Helpline — 1930',
          detail:
              '24/7 toll-free helpline for reporting financial cyber fraud immediately during the Golden Hour.',
          tag: '24/7 Helpline',
        ),
        _ResourceItem(
          title: 'National Cyber Crime Reporting Portal',
          detail:
              'File online complaints for financial scams, phishing, identity theft, and social media abuse.',
          tag: 'cybercrime.gov.in',
        ),
        _ResourceItem(
          title: 'Bank Fraud & Card Block Desk',
          detail:
              'Use the official phone number on the back of your debit/credit card to freeze compromised accounts.',
          tag: 'Immediate Action',
        ),
      ],
    ),
    _ResourceSection(
      title: 'Trusted Cybersecurity Awareness',
      icon: Icons.school_outlined,
      accentColor: ScamoraColors.neonCyan,
      items: [
        _ResourceItem(
          title: 'CERT-In Security Advisories',
          detail:
              'Indian Computer Emergency Response Team alerts covering active phishing, malware, and software vulnerabilities.',
          tag: 'cert-in.org.in',
        ),
        _ResourceItem(
          title: 'RBI Kehta Hai (Financial Safety)',
          detail:
              'Reserve Bank of India public awareness guides on safe UPI, ATM, card, and digital banking practices.',
          tag: 'rbi.org.in',
        ),
        _ResourceItem(
          title: 'Cyber Swachhta Kendra',
          detail:
              'Government botnet cleaning and malware analysis center offering free security tools.',
          tag: 'csk.gov.in',
        ),
      ],
    ),
    _ResourceSection(
      title: 'Useful Official Links',
      icon: Icons.link_rounded,
      accentColor: ScamoraColors.skyBlue,
      items: [
        _ResourceItem(
          title: 'Sanchar Saathi Portal',
          detail:
              'Block lost/stolen phones and check mobile connections registered in your name.',
          tag: 'sancharsaathi.gov.in',
        ),
        _ResourceItem(
          title: 'Chakshu (Report Suspected Fraud Calls/SMS)',
          detail:
              'Report suspected spam, phishing SMS, and fraudulent calls to telecom authorities.',
          tag: 'sancharsaathi.gov.in/sfc',
        ),
        _ResourceItem(
          title: 'UIDAI Biometric Lock Portal',
          detail:
              'Lock or unlock Aadhaar biometrics to prevent unauthorized identity verification.',
          tag: 'myaadhaar.uidai.gov.in',
        ),
      ],
    ),
    _ResourceSection(
      title: 'Essential Safety Guidelines',
      icon: Icons.verified_user_outlined,
      accentColor: ScamoraColors.emeraldGreen,
      items: [
        _ResourceItem(
          title: 'Verify Before You Click or Pay',
          detail:
              'Never tap links in urgent SMS messages or scan QR codes to receive money.',
        ),
        _ResourceItem(
          title: 'Enable Two-Factor Authentication (2FA)',
          detail:
              'Protect banking, email, and social accounts with strong unique passwords and 2FA.',
        ),
        _ResourceItem(
          title: 'Preserve Digital Evidence',
          detail:
              'Always keep screenshots, transaction IDs, URLs, and caller numbers before blocking scammers.',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      appBar: AppBar(
        title: const Text('Safety Resources'),
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(ScamoraSpacing.lg),
          itemCount: _sections.length + 1,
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
                      'VERIFIED REFERENCE DIRECTORY',
                      style: ScamoraTypography.labelMedium.copyWith(
                        letterSpacing: 1.4,
                        color: ScamoraColors.neonCyan,
                      ),
                    ),
                    const SizedBox(height: ScamoraSpacing.xs),
                    Text(
                      'Trusted Safety Resources',
                      style: ScamoraTypography.headlineMedium,
                    ),
                    const SizedBox(height: ScamoraSpacing.xs),
                    Text(
                      'Access official reporting channels, cybersecurity advisories, and practical safety guidelines in one place.',
                      style: ScamoraTypography.bodyMedium,
                    ),
                  ],
                ),
              );
            }

            return _ResourceSectionCard(
              section: _sections[index - 1],
              bookmarksContext: bookmarksContext,
            );
          },
        ),
      ),
    );
  }
}

class _ResourceSectionCard extends StatelessWidget {
  const _ResourceSectionCard({
    required this.section,
    this.bookmarksContext,
  });

  final _ResourceSection section;
  final BookmarksContext? bookmarksContext;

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
                  color: section.accentColor.withValues(alpha: 0.14),
                  borderRadius: ScamoraRadius.button,
                ),
                child: Icon(
                  section.icon,
                  color: section.accentColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: ScamoraSpacing.sm + 4),
              Expanded(
                child: Text(
                  section.title,
                  style: ScamoraTypography.titleMedium.copyWith(
                    color: section.accentColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: ScamoraSpacing.md),
          for (var i = 0; i < section.items.length; i++) ...[
            _ResourceRow(
              item: section.items[i],
              accentColor: section.accentColor,
              bookmarksContext: bookmarksContext,
            ),
            if (i < section.items.length - 1)
              const SizedBox(height: ScamoraSpacing.sm),
          ],
        ],
      ),
    );
  }
}

class _ResourceRow extends StatelessWidget {
  const _ResourceRow({
    required this.item,
    required this.accentColor,
    this.bookmarksContext,
  });

  final _ResourceItem item;
  final Color accentColor;
  final BookmarksContext? bookmarksContext;

  @override
  Widget build(BuildContext context) {
    final bookmarkId = 'article_${item.title.toLowerCase().replaceAll(' ', '_')}';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(ScamoraSpacing.sm + 4),
      decoration: BoxDecoration(
        color: ScamoraColors.midnightBlack,
        borderRadius: ScamoraRadius.button,
        border: Border.all(color: ScamoraColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.title,
                  style: ScamoraTypography.titleMedium,
                ),
              ),
              if (item.tag != null) ...[
                const SizedBox(width: ScamoraSpacing.sm),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ScamoraSpacing.sm,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.14),
                    borderRadius: ScamoraRadius.pill,
                  ),
                  child: Text(
                    item.tag!,
                    style: ScamoraTypography.labelMedium.copyWith(
                      fontSize: 10,
                      color: accentColor,
                    ),
                  ),
                ),
              ],
              if (bookmarksContext != null)
                ListenableBuilder(
                  listenable: bookmarksContext!,
                  builder: (context, _) {
                    final saved = bookmarksContext!.isBookmarked(bookmarkId);
                    return IconButton(
                      visualDensity: VisualDensity.compact,
                      tooltip: saved ? 'Remove bookmark' : 'Bookmark article',
                      icon: Icon(
                        saved
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        size: 20,
                        color: saved
                            ? ScamoraColors.emeraldGreen
                            : ScamoraColors.textMuted,
                      ),
                      onPressed: () {
                        bookmarksContext!.toggleBookmark(
                          BookmarkItem(
                            id: bookmarkId,
                            type: BookmarkType.article,
                            title: item.title,
                            subtitle: item.detail,
                          ),
                        );
                      },
                    );
                  },
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            item.detail,
            style: ScamoraTypography.bodySmall.copyWith(
              color: ScamoraColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
