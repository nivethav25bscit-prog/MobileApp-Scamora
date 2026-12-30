import 'package:material_ui/material_ui.dart';
import '../context/auth_context.dart';
import '../data/scam_categories.dart';
import '../theme/theme.dart';
import '../widgets/scam_category_card.dart';
import 'message_checker_screen.dart';
import 'quiz_screen.dart';
import 'rights_screen.dart';
import 'scam_details_screen.dart';
import 'scam_examples_screen.dart';

class _StatItem {
  const _StatItem({
    required this.value,
    required this.label,
    required this.color,
  });

  final String value;
  final String label;
  final Color color;
}

/// Scamora cybersecurity & legal awareness dashboard.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.user,
    required this.onLogout,
  });

  final ScamoraUser user;
  final VoidCallback onLogout;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  static const List<_StatItem> _stats = [
    _StatItem(
      value: '9',
      label: 'Scam Categories',
      color: ScamoraColors.neonCyan,
    ),
    _StatItem(
      value: '8',
      label: 'Legal Rights',
      color: ScamoraColors.emeraldGreen,
    ),
    _StatItem(
      value: '24/7',
      label: 'Cyber Helpline',
      color: ScamoraColors.warningYellow,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ScamCategory> get _filteredCategories {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return scamCategories;
    return scamCategories
        .where(
          (item) =>
              item.title.toLowerCase().contains(query) ||
              item.description.toLowerCase().contains(query) ||
              item.warningLevel.label.toLowerCase().contains(query),
        )
        .toList();
  }

  void _openCategoryDetail(ScamCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ScamDetailsScreen(category: category),
      ),
    );
  }

  void _openRightsScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const RightScreen(),
      ),
    );
  }

  void _openQuizScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const QuizScreen(),
      ),
    );
  }

  void _openExamplesScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const ScamExamplesScreen(),
      ),
    );
  }

  void _openMessageCheckerScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const MessageCheckerScreen(),
      ),
    );
  }

  void _openEmergencyHelpSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: ScamoraColors.deepNavy,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(ScamoraRadius.xl),
        ),
        side: BorderSide(color: ScamoraColors.dangerRed, width: 1),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.all(ScamoraSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.emergency_outlined,
                    color: ScamoraColors.dangerRed,
                    size: 28,
                  ),
                  const SizedBox(width: ScamoraSpacing.sm),
                  Text(
                    'Emergency Scam Response',
                    style: ScamoraTypography.headlineMedium.copyWith(
                      color: ScamoraColors.dangerRed,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: ScamoraSpacing.md),
              const _EmergencyStepTile(
                step: '1',
                title: 'Freeze Financial Accounts',
                description:
                    'Call your bank immediately to block cards, UPI IDs, and net banking.',
              ),
              const SizedBox(height: ScamoraSpacing.sm),
              const _EmergencyStepTile(
                step: '2',
                title: 'Report to Cybercrime Helpline',
                description:
                    'Dial 1930 or file an official complaint at cybercrime.gov.in.',
              ),
              const SizedBox(height: ScamoraSpacing.sm),
              const _EmergencyStepTile(
                step: '3',
                title: 'Preserve All Evidence',
                description:
                    'Save transaction IDs, screenshots, caller numbers, and message logs.',
              ),
              const SizedBox(height: ScamoraSpacing.lg),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ScamoraColors.dangerRed,
                  foregroundColor: ScamoraColors.midnightBlack,
                ),
                onPressed: () => Navigator.of(sheetContext).pop(),
                child: const Text('Close'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = _filteredCategories;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: ScamoraColors.midnightBlack,
        appBar: AppBar(
          title: Row(
            children: [
              const Icon(
                Icons.shield_outlined,
                color: ScamoraColors.emeraldGreen,
                size: 22,
              ),
              const SizedBox(width: ScamoraSpacing.sm),
              Text(
                'SCAMORA',
                style: ScamoraTypography.titleLarge.copyWith(
                  letterSpacing: 2.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: 'Logout',
              icon: const Icon(
                Icons.logout_rounded,
                color: ScamoraColors.skyBlue,
              ),
              onPressed: widget.onLogout,
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(ScamoraSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Welcome message banner
                Container(
                  padding: const EdgeInsets.all(ScamoraSpacing.lg),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        ScamoraColors.deepNavy,
                        ScamoraColors.surfaceElevated,
                      ],
                    ),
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
                        'LEGAL AWARENESS DASHBOARD',
                        style: ScamoraTypography.labelMedium.copyWith(
                          letterSpacing: 1.4,
                          color: ScamoraColors.neonCyan,
                        ),
                      ),
                      const SizedBox(height: ScamoraSpacing.sm),
                      Text(
                        'Welcome, ${widget.user.name}',
                        style: ScamoraTypography.headlineLarge,
                      ),
                      const SizedBox(height: ScamoraSpacing.xs),
                      Text(
                        'Stay Alert. Stay Safe. Explore scam definitions, legal rights, and quick guidance.',
                        style: ScamoraTypography.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.lg),

                // Search bar
                TextField(
                  controller: _searchController,
                  style: ScamoraTypography.bodyLarge,
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search scam types, rights, or topics...',
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: ScamoraColors.neonCyan,
                    ),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            tooltip: 'Clear search',
                            icon: const Icon(
                              Icons.close_rounded,
                              color: ScamoraColors.textSecondary,
                            ),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _searchQuery = '';
                              });
                            },
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.lg),

                // Scam awareness statistics
                Text(
                  'Scam Awareness Snapshot',
                  style: ScamoraTypography.titleLarge,
                ),
                const SizedBox(height: ScamoraSpacing.sm),
                Row(
                  children: [
                    for (var i = 0; i < _stats.length; i++) ...[
                      Expanded(child: _StatCard(item: _stats[i])),
                      if (i < _stats.length - 1)
                        const SizedBox(width: ScamoraSpacing.sm),
                    ],
                  ],
                ),
                const SizedBox(height: ScamoraSpacing.lg),

                // Category shortcuts
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Category Shortcuts',
                      style: ScamoraTypography.titleLarge,
                    ),
                    Text(
                      '${categories.length} topics',
                      style: ScamoraTypography.bodySmall.copyWith(
                        color: ScamoraColors.skyBlue,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ScamoraSpacing.sm),
                if (categories.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(ScamoraSpacing.lg),
                    decoration: BoxDecoration(
                      color: ScamoraColors.deepNavy,
                      borderRadius: ScamoraRadius.card,
                      border: Border.all(color: ScamoraColors.borderSubtle),
                    ),
                    child: Text(
                      'No categories match "$_searchQuery".',
                      textAlign: TextAlign.center,
                      style: ScamoraTypography.bodyMedium,
                    ),
                  )
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: categories.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: ScamoraSpacing.sm),
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      return ScamCategoryCard(
                        category: category,
                        onTap: () => _openCategoryDetail(category),
                      );
                    },
                  ),
                const SizedBox(height: ScamoraSpacing.lg),

                // Rights & Responsibilities quick access card
                InkWell(
                  borderRadius: ScamoraRadius.card,
                  onTap: _openRightsScreen,
                  child: Container(
                    padding: const EdgeInsets.all(ScamoraSpacing.md),
                    decoration: BoxDecoration(
                      color: ScamoraColors.deepNavy,
                      borderRadius: ScamoraRadius.card,
                      border: Border.all(
                        color: ScamoraColors.emeraldGreen.withValues(alpha: 0.45),
                      ),
                      boxShadow: ScamoraShadows.sm,
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(ScamoraSpacing.sm + 2),
                          decoration: BoxDecoration(
                            color: ScamoraColors.emeraldGreen.withValues(alpha: 0.14),
                            borderRadius: ScamoraRadius.button,
                          ),
                          child: const Icon(
                            Icons.gavel_outlined,
                            color: ScamoraColors.emeraldGreen,
                          ),
                        ),
                        const SizedBox(width: ScamoraSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Rights & Responsibilities',
                                style: ScamoraTypography.titleMedium,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Learn your digital safety rights, privacy duties, and scam response steps.',
                                style: ScamoraTypography.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: ScamoraColors.emeraldGreen,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.md),

                // Interactive Quiz quick access card
                InkWell(
                  borderRadius: ScamoraRadius.card,
                  onTap: _openQuizScreen,
                  child: Container(
                    padding: const EdgeInsets.all(ScamoraSpacing.md),
                    decoration: BoxDecoration(
                      color: ScamoraColors.deepNavy,
                      borderRadius: ScamoraRadius.card,
                      border: Border.all(
                        color: ScamoraColors.neonCyan.withValues(alpha: 0.45),
                      ),
                      boxShadow: ScamoraShadows.sm,
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(ScamoraSpacing.sm + 2),
                          decoration: BoxDecoration(
                            color: ScamoraColors.neonCyan.withValues(alpha: 0.14),
                            borderRadius: ScamoraRadius.button,
                          ),
                          child: const Icon(
                            Icons.quiz_outlined,
                            color: ScamoraColors.neonCyan,
                          ),
                        ),
                        const SizedBox(width: ScamoraSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Scam Awareness Quiz',
                                style: ScamoraTypography.titleMedium,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Test your knowledge across 20 real-world scam scenarios.',
                                style: ScamoraTypography.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: ScamoraColors.neonCyan,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.md),

                // Real-Life Scam Examples quick access card
                InkWell(
                  borderRadius: ScamoraRadius.card,
                  onTap: _openExamplesScreen,
                  child: Container(
                    padding: const EdgeInsets.all(ScamoraSpacing.md),
                    decoration: BoxDecoration(
                      color: ScamoraColors.deepNavy,
                      borderRadius: ScamoraRadius.card,
                      border: Border.all(
                        color: ScamoraColors.skyBlue.withValues(alpha: 0.45),
                      ),
                      boxShadow: ScamoraShadows.sm,
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(ScamoraSpacing.sm + 2),
                          decoration: BoxDecoration(
                            color: ScamoraColors.skyBlue.withValues(alpha: 0.14),
                            borderRadius: ScamoraRadius.button,
                          ),
                          child: const Icon(
                            Icons.mark_chat_read_outlined,
                            color: ScamoraColors.skyBlue,
                          ),
                        ),
                        const SizedBox(width: ScamoraSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Real-Life Scam Examples',
                                style: ScamoraTypography.titleMedium,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Inspect fake messages, job offers, links, and payment traps.',
                                style: ScamoraTypography.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: ScamoraColors.skyBlue,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.md),

                // Suspicious Message Checker quick access card
                InkWell(
                  borderRadius: ScamoraRadius.card,
                  onTap: _openMessageCheckerScreen,
                  child: Container(
                    padding: const EdgeInsets.all(ScamoraSpacing.md),
                    decoration: BoxDecoration(
                      color: ScamoraColors.deepNavy,
                      borderRadius: ScamoraRadius.card,
                      border: Border.all(
                        color: ScamoraColors.warningYellow.withValues(alpha: 0.45),
                      ),
                      boxShadow: ScamoraShadows.sm,
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(ScamoraSpacing.sm + 2),
                          decoration: BoxDecoration(
                            color: ScamoraColors.warningYellow
                                .withValues(alpha: 0.14),
                            borderRadius: ScamoraRadius.button,
                          ),
                          child: const Icon(
                            Icons.manage_search_rounded,
                            color: ScamoraColors.warningYellow,
                          ),
                        ),
                        const SizedBox(width: ScamoraSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Suspicious Message Checker',
                                style: ScamoraTypography.titleMedium,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Paste an SMS, email, or link for rule-based risk analysis.',
                                style: ScamoraTypography.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: ScamoraColors.warningYellow,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.lg),

                // Daily safety tip
                Container(
                  padding: const EdgeInsets.all(ScamoraSpacing.md),
                  decoration: BoxDecoration(
                    color: ScamoraColors.deepNavy,
                    borderRadius: ScamoraRadius.card,
                    border: Border.all(
                      color: ScamoraColors.warningYellow.withValues(alpha: 0.55),
                    ),
                    boxShadow: ScamoraShadows.sm,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(ScamoraSpacing.sm),
                        decoration: BoxDecoration(
                          color: ScamoraColors.warningYellow.withValues(alpha: 0.14),
                          borderRadius: ScamoraRadius.button,
                        ),
                        child: const Icon(
                          Icons.lightbulb_outline_rounded,
                          color: ScamoraColors.warningYellow,
                        ),
                      ),
                      const SizedBox(width: ScamoraSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Daily Safety Tip',
                              style: ScamoraTypography.titleMedium.copyWith(
                                color: ScamoraColors.warningYellow,
                              ),
                            ),
                            const SizedBox(height: ScamoraSpacing.xs),
                            Text(
                              'Never share OTPs, PINs, or remote-access codes. Official banks and courts never ask for credentials over phone or SMS.',
                              style: ScamoraTypography.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: ScamoraSpacing.lg),

                // Emergency help button
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ScamoraColors.dangerRed,
                    foregroundColor: ScamoraColors.midnightBlack,
                    padding: const EdgeInsets.symmetric(
                      horizontal: ScamoraSpacing.lg,
                      vertical: ScamoraSpacing.md,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: ScamoraRadius.button,
                    ),
                  ),
                  onPressed: _openEmergencyHelpSheet,
                  icon: const Icon(Icons.emergency_outlined),
                  label: const Text('Emergency Help'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.item});

  final _StatItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: ScamoraSpacing.sm,
        vertical: ScamoraSpacing.md,
      ),
      decoration: BoxDecoration(
        color: ScamoraColors.deepNavy,
        borderRadius: ScamoraRadius.card,
        border: Border.all(color: item.color.withValues(alpha: 0.4)),
        boxShadow: ScamoraShadows.sm,
      ),
      child: Column(
        children: [
          Text(
            item.value,
            style: ScamoraTypography.headlineLarge.copyWith(color: item.color),
          ),
          const SizedBox(height: ScamoraSpacing.xs),
          Text(
            item.label,
            textAlign: TextAlign.center,
            style: ScamoraTypography.bodySmall.copyWith(
              color: ScamoraColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmergencyStepTile extends StatelessWidget {
  const _EmergencyStepTile({
    required this.step,
    required this.title,
    required this.description,
  });

  final String step;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 13,
          backgroundColor: ScamoraColors.dangerRed,
          child: Text(
            step,
            style: ScamoraTypography.labelMedium.copyWith(
              color: ScamoraColors.midnightBlack,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: ScamoraSpacing.sm + 4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: ScamoraTypography.titleMedium),
              const SizedBox(height: 2),
              Text(description, style: ScamoraTypography.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
