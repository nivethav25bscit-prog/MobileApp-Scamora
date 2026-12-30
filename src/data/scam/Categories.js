/**
 * Scamora Scam Categories Data
 * Domain: Legal Awareness
 */

export const WARNING_LEVELS = {
  CRITICAL: 'Critical',
  HIGH: 'High',
  MEDIUM: 'Medium',
};

export const SCAM_CATEGORIES = [
  {
    id: 'online-shopping',
    title: 'Online Shopping Scams',
    description:
      'Fake e-commerce storefronts, counterfeit listings, and advance-payment traps that never deliver.',
    icon: 'shopping-bag',
    warningLevel: WARNING_LEVELS.HIGH,
  },
  {
    id: 'upi',
    title: 'UPI Scams',
    description:
      'Fraudulent collect requests, fake QR codes, and screen-sharing tricks that drain bank accounts.',
    icon: 'qr-code-scanner',
    warningLevel: WARNING_LEVELS.CRITICAL,
  },
  {
    id: 'phishing',
    title: 'Phishing Scams',
    description:
      'Deceptive emails, SMS links, and spoofed login pages designed to steal credentials and OTPs.',
    icon: 'phishing',
    warningLevel: WARNING_LEVELS.CRITICAL,
  },
  {
    id: 'job',
    title: 'Job Scams',
    description:
      'Bogus work-from-home offers, fake recruitment fees, and task-based deposit frauds.',
    icon: 'work-outline',
    warningLevel: WARNING_LEVELS.HIGH,
  },
  {
    id: 'investment',
    title: 'Investment Scams',
    description:
      'Guaranteed-return crypto, Ponzi schemes, and unregistered trading apps that block withdrawals.',
    icon: 'trending-up',
    warningLevel: WARNING_LEVELS.CRITICAL,
  },
  {
    id: 'lottery',
    title: 'Lottery Scams',
    description:
      'Unsolicited prize notifications demanding processing fees, taxes, or bank details to claim winnings.',
    icon: 'confirmation-number',
    warningLevel: WARNING_LEVELS.MEDIUM,
  },
  {
    id: 'social-media',
    title: 'Social Media Scams',
    description:
      'Impersonation accounts, compromised friend profiles, and fake giveaway links on social platforms.',
    icon: 'share',
    warningLevel: WARNING_LEVELS.HIGH,
  },
  {
    id: 'banking',
    title: 'Banking Scams',
    description:
      'Fake KYC update calls, card-skimming alerts, and vishing attempts posing as bank officials.',
    icon: 'account-balance',
    warningLevel: WARNING_LEVELS.CRITICAL,
  },
  {
    id: 'identity-theft',
    title: 'Identity Theft',
    description:
      'Unauthorized use of government IDs, SIM swapping, and stolen personal data to open accounts or loans.',
    icon: 'badge',
    warningLevel: WARNING_LEVELS.CRITICAL,
  },
];

export default SCAM_CATEGORIES;
