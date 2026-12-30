import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';

/// Warning severity level for a scam category.
enum WarningLevel {
  critical('Critical', ScamoraColors.dangerRed),
  high('High', ScamoraColors.warningYellow),
  medium('Medium', ScamoraColors.skyBlue);

  const WarningLevel(this.label, this.color);

  final String label;
  final Color color;
}

/// Structured metadata for a scam awareness category.
class ScamCategory {
  const ScamCategory({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.warningLevel,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final WarningLevel warningLevel;
}

/// Official Scamora scam categories dataset.
const List<ScamCategory> scamCategories = [
  ScamCategory(
    id: 'online-shopping',
    title: 'Online Shopping',
    description:
        'Fake e-commerce storefronts, counterfeit listings, and advance-payment traps that never deliver.',
    icon: Icons.shopping_bag_outlined,
    warningLevel: WarningLevel.high,
  ),
  ScamCategory(
    id: 'upi',
    title: 'UPI Scams',
    description:
        'Fraudulent collect requests, fake QR codes, and screen-sharing tricks that drain bank accounts.',
    icon: Icons.qr_code_scanner_rounded,
    warningLevel: WarningLevel.critical,
  ),
  ScamCategory(
    id: 'phishing',
    title: 'Phishing',
    description:
        'Deceptive emails, SMS links, and spoofed login pages designed to steal credentials and OTPs.',
    icon: Icons.phishing_outlined,
    warningLevel: WarningLevel.critical,
  ),
  ScamCategory(
    id: 'job',
    title: 'Job Scams',
    description:
        'Bogus work-from-home offers, fake recruitment fees, and task-based deposit frauds.',
    icon: Icons.work_outline_rounded,
    warningLevel: WarningLevel.high,
  ),
  ScamCategory(
    id: 'investment',
    title: 'Investment Scams',
    description:
        'Guaranteed-return crypto, Ponzi schemes, and unregistered trading apps that block withdrawals.',
    icon: Icons.trending_up_rounded,
    warningLevel: WarningLevel.critical,
  ),
  ScamCategory(
    id: 'lottery',
    title: 'Lottery Scams',
    description:
        'Unsolicited prize notifications demanding processing fees, taxes, or bank details to claim winnings.',
    icon: Icons.confirmation_number_outlined,
    warningLevel: WarningLevel.medium,
  ),
  ScamCategory(
    id: 'social-media',
    title: 'Social Media',
    description:
        'Impersonation accounts, compromised friend profiles, and fake giveaway links on social platforms.',
    icon: Icons.share_outlined,
    warningLevel: WarningLevel.high,
  ),
  ScamCategory(
    id: 'banking',
    title: 'Banking Scams',
    description:
        'Fake KYC update calls, card-skimming alerts, and vishing attempts posing as bank officials.',
    icon: Icons.account_balance_outlined,
    warningLevel: WarningLevel.critical,
  ),
  ScamCategory(
    id: 'identity-theft',
    title: 'Identity Theft',
    description:
        'Unauthorized use of government IDs, SIM swapping, and stolen personal data to open accounts or loans.',
    icon: Icons.badge_outlined,
    warningLevel: WarningLevel.critical,
  ),
];
