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

/// Structured metadata and awareness content for a scam category.
class ScamCategory {
  const ScamCategory({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.warningLevel,
    required this.meaning,
    required this.howItWorks,
    required this.warningSigns,
    required this.preventionMethods,
    required this.practicalExample,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final WarningLevel warningLevel;
  final String meaning;
  final List<String> howItWorks;
  final List<String> warningSigns;
  final List<String> preventionMethods;
  final String practicalExample;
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
    meaning:
        'Online shopping scams occur when fraudsters create deceptive websites, social media stores, or marketplace listings to collect payment for goods that are counterfeit, defective, or never shipped.',
    howItWorks: [
      'Scammers run ads offering high-demand electronics or branded items at huge discounts.',
      'Buyers are directed outside trusted marketplaces to pay via direct bank transfer or UPI.',
      'Once payment is made, the seller blocks the buyer or sends an empty/fake parcel.',
    ],
    warningSigns: [
      'Prices 60%–80% lower than every authorized retailer.',
      'No verified customer support number, physical address, or return policy.',
      'Pressure to pay immediately via direct transfer instead of escrow or COD.',
    ],
    preventionMethods: [
      'Shop only on verified platforms with buyer protection and HTTPS.',
      'Check domain age, independent reviews, and official brand seller lists.',
      'Use credit cards or protected payment gateways rather than direct transfers.',
    ],
    practicalExample:
        'Riya saw a sponsored ad for a smartphone at 70% off. The site only accepted advance UPI payment. After paying, the website vanished and no order confirmation ever arrived.',
  ),
  ScamCategory(
    id: 'upi',
    title: 'UPI Scams',
    description:
        'Fraudulent collect requests, fake QR codes, and screen-sharing tricks that drain bank accounts.',
    icon: Icons.qr_code_scanner_rounded,
    warningLevel: WarningLevel.critical,
    meaning:
        'UPI scams exploit instant payment workflows by tricking victims into authorizing outgoing transfers while believing they are receiving money or verifying an account.',
    howItWorks: [
      'A scammer sends a "Collect Request" or QR code claiming it is needed to receive a refund or buyer payment.',
      'They instruct the victim to enter their UPI PIN to "credit" the funds.',
      'Entering the PIN actually debits the victim’s bank account immediately.',
    ],
    warningSigns: [
      'Being asked to enter your UPI PIN or scan a QR code to receive money.',
      'Requests to install remote screen-sharing apps like AnyDesk or TeamViewer.',
      'Urgency to approve a collect request before it expires.',
    ],
    preventionMethods: [
      'Remember: a UPI PIN is only required to send money, never to receive it.',
      'Decline unknown collect requests and block suspicious handles.',
      'Never install screen-sharing apps while handling banking or UPI apps.',
    ],
    practicalExample:
        'While selling a bicycle online, Aarav received a QR code from the "buyer" to receive a ₹5,000 advance. Scanning it and entering his PIN debited ₹5,000 from his account instead.',
  ),
  ScamCategory(
    id: 'phishing',
    title: 'Phishing',
    description:
        'Deceptive emails, SMS links, and spoofed login pages designed to steal credentials and OTPs.',
    icon: Icons.phishing_outlined,
    warningLevel: WarningLevel.critical,
    meaning:
        'Phishing is a social engineering attack where scammers impersonate banks, couriers, or government agencies via messages or emails to steal passwords, card details, and OTPs.',
    howItWorks: [
      'Victims receive an urgent SMS or email warning of account suspension or a failed delivery.',
      'A shortened or lookalike link leads to a cloned login page.',
      'Credentials and OTPs entered on the fake site are captured in real time.',
    ],
    warningSigns: [
      'Misspelled sender domains or strange URLs (e.g., bank-verify-now.xyz).',
      'Threats of immediate account freeze or legal action within hours.',
      'Generic greetings and requests for sensitive credentials or card PINs.',
    ],
    preventionMethods: [
      'Never click links in unsolicited SMS or emails; open official apps directly.',
      'Enable two-factor authentication (2FA) and inspect URLs carefully.',
      'Report phishing messages to your bank and national cybercrime portal.',
    ],
    practicalExample:
        'Meera received an SMS stating her electricity would be disconnected tonight with a "pay now" link. Entering her card and OTP on the link resulted in an unauthorized ₹18,000 charge.',
  ),
  ScamCategory(
    id: 'job',
    title: 'Job Scams',
    description:
        'Bogus work-from-home offers, fake recruitment fees, and task-based deposit frauds.',
    icon: Icons.work_outline_rounded,
    warningLevel: WarningLevel.high,
    meaning:
        'Job scams lure seekers with high-paying remote roles or simple daily tasks, then extract registration fees, training charges, or escalating "security deposits."',
    howItWorks: [
      'Recruiters contact victims via messaging apps offering easy part-time income.',
      'Small initial payouts build trust before asking for larger deposits to unlock "VIP tasks."',
      'Once large sums are deposited, withdrawals are frozen behind fake tax or penalty fees.',
    ],
    warningSigns: [
      'Guaranteed high income for liking videos or rating products with no interview.',
      'Requests for upfront registration, laptop, or task-activation fees.',
      'Communication solely on Telegram or WhatsApp using free email domains.',
    ],
    preventionMethods: [
      'Legitimate employers never charge candidates to apply or unlock salary payouts.',
      'Verify job openings on the company’s official careers page.',
      'Protect your ID documents and bank details until an offer is formally verified.',
    ],
    practicalExample:
        'Karan joined a Telegram "product review" job. After earning ₹300 on small tasks, he was asked to deposit ₹25,000 for higher commissions, after which the group disappeared.',
  ),
  ScamCategory(
    id: 'investment',
    title: 'Investment Scams',
    description:
        'Guaranteed-return crypto, Ponzi schemes, and unregistered trading apps that block withdrawals.',
    icon: Icons.trending_up_rounded,
    warningLevel: WarningLevel.critical,
    meaning:
        'Investment scams promise abnormally high, risk-free returns through fake trading dashboards, crypto pools, or Ponzi structures that collapse when withdrawals are requested.',
    howItWorks: [
      'Scammers showcase fabricated profit screenshots on social media or group chats.',
      'Victims deposit funds into an unregulated app showing fake growing balances.',
      'When trying to withdraw, victims are told to pay "unlocking taxes" or are locked out.',
    ],
    warningSigns: [
      'Promises of guaranteed daily or weekly profits with zero risk.',
      'Pressure to recruit friends or invest before an exclusive window closes.',
      'Apps downloaded via APK links instead of official app stores.',
    ],
    preventionMethods: [
      'Verify brokers and advisors with official financial regulators (e.g., SEBI).',
      'Avoid unregulated trading apps and unsolicited crypto investment groups.',
      'Be skeptical of any scheme promising guaranteed market returns.',
    ],
    practicalExample:
        'Dev invested ₹50,000 in a fake trading app recommended in a chat group. The app showed ₹1.8 lakh in profits, but demanded a 20% "withdrawal fee" and blocked his account.',
  ),
  ScamCategory(
    id: 'lottery',
    title: 'Lottery Scams',
    description:
        'Unsolicited prize notifications demanding processing fees, taxes, or bank details to claim winnings.',
    icon: Icons.confirmation_number_outlined,
    warningLevel: WarningLevel.medium,
    meaning:
        'Lottery and prize scams falsely inform victims that they have won a cash jackpot or luxury gift, requiring advance payment of taxes or processing fees.',
    howItWorks: [
      'A message or call congratulates the victim on winning an international draw.',
      'To release the prize, the victim is asked to pay courier, customs, or tax charges.',
      'Each payment triggers a new fee until the victim stops paying.',
    ],
    warningSigns: [
      'Winning a lottery or sweepstakes you never entered.',
      'Requests to pay fees in advance via gift cards, crypto, or wire transfer.',
      'Insistence on keeping the win confidential.',
    ],
    preventionMethods: [
      'Ignore and block unsolicited prize notifications.',
      'Never pay upfront fees to claim a prize or reward.',
      'Verify any legitimate contest directly through the organizer’s official site.',
    ],
    practicalExample:
        'Sonia received an email claiming she won ₹25 lakh in a brand anniversary draw and had to pay ₹7,500 for "tax clearance." No prize existed.',
  ),
  ScamCategory(
    id: 'social-media',
    title: 'Social Media',
    description:
        'Impersonation accounts, compromised friend profiles, and fake giveaway links on social platforms.',
    icon: Icons.share_outlined,
    warningLevel: WarningLevel.high,
    meaning:
        'Social media scams use cloned profiles, hacked accounts, or fake giveaways to trick followers into sending emergency money or revealing login credentials.',
    howItWorks: [
      'Attackers clone a friend’s profile photo and name or hijack their account.',
      'They message contacts with an urgent medical or travel emergency requesting money.',
      'Alternatively, fake giveaway posts ask users to log in via phishing links.',
    ],
    warningSigns: [
      'A friend’s account suddenly asking for urgent money via a new handle.',
      'Giveaway posts requiring bank details or password entry to claim a gift.',
      'Suspicious links sent in direct messages without context.',
    ],
    preventionMethods: [
      'Call your friend on their known phone number before sending money.',
      'Enable 2FA on all social accounts and review active login sessions.',
      'Report impersonation profiles directly to the platform.',
    ],
    practicalExample:
        'Neha received a DM from a cloned profile of her cousin asking for ₹10,000 for a hospital bill. Calling her cousin directly revealed the account was a fake.',
  ),
  ScamCategory(
    id: 'banking',
    title: 'Banking Scams',
    description:
        'Fake KYC update calls, card-skimming alerts, and vishing attempts posing as bank officials.',
    icon: Icons.account_balance_outlined,
    warningLevel: WarningLevel.critical,
    meaning:
        'Banking scams involve fraudsters posing as bank support, card security, or KYC officers to extract card numbers, CVVs, net-banking passwords, or OTPs.',
    howItWorks: [
      'A caller claims your debit card or bank account will be blocked unless KYC is updated immediately.',
      'They ask you to read out an OTP or fill a fake KYC form.',
      'With the OTP, they authorize fraudulent transfers or card-not-present transactions.',
    ],
    warningSigns: [
      'Callers asking for your CVV, ATM PIN, net-banking password, or OTP.',
      'Threats that your account will be frozen within minutes if you hang up.',
      'Requests to forward banking SMS messages to another number.',
    ],
    preventionMethods: [
      'Banks never ask for PINs, CVVs, passwords, or OTPs over phone or SMS.',
      'Hang up and call the official helpline printed on the back of your card.',
      'Set daily transaction limits and enable instant SMS/email alerts.',
    ],
    practicalExample:
        'A caller claiming to be from bank security told Arjun his card was compromised and asked for the OTP to "cancel" a transaction. Sharing it authorized a ₹32,000 transfer.',
  ),
  ScamCategory(
    id: 'identity-theft',
    title: 'Identity Theft',
    description:
        'Unauthorized use of government IDs, SIM swapping, and stolen personal data to open accounts or loans.',
    icon: Icons.badge_outlined,
    warningLevel: WarningLevel.critical,
    meaning:
        'Identity theft occurs when criminals obtain your personal identifiers (government IDs, phone number, biometrics, or financial data) to impersonate you for loans, SIM swaps, or fraud.',
    howItWorks: [
      'Scammers collect leaked or shared ID copies from unsecured forms or phishing.',
      'They may execute a SIM swap to intercept bank OTPs or apply for instant credit.',
      'Victims often discover the theft only when loan recovery notices or credit alerts arrive.',
    ],
    warningSigns: [
      'Sudden loss of mobile network signal (possible SIM swap attack).',
      'Unfamiliar credit inquiries, loans, or bank accounts on your credit report.',
      'Password reset emails or OTPs you did not request.',
    ],
    preventionMethods: [
      'Watermark shared ID copies with purpose and date; avoid uploading IDs to unverified sites.',
      'Lock biometrics where supported and use strong, unique passwords.',
      'Monitor your credit report regularly and report unauthorized SIM deactivation immediately.',
    ],
    practicalExample:
        'Vikram’s mobile network suddenly dropped for hours. Scammers had ported his SIM using stolen ID details and used his OTPs to take out an instant personal loan.',
  ),
];
