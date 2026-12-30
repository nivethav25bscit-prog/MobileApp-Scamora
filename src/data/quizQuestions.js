/**
 * Scamora Quiz Questions Dataset (20 questions)
 * Topics: UPI Fraud, Phishing, Fake Jobs, OTP Theft, Online Shopping Scams
 */

export const QUIZ_QUESTIONS = [
  // UPI Fraud (4 questions)
  {
    id: 1,
    topic: 'UPI Fraud',
    question: 'When is entering your UPI PIN required?',
    options: [
      'When receiving a refund from a merchant',
      'Only when sending or authorizing outgoing money',
      'When verifying your bank account for a prize',
      'When scanning a QR code to receive payment',
    ],
    correctIndex: 1,
    correctAnswer: 'Only when sending or authorizing outgoing money',
    explanation:
      'A UPI PIN is strictly for debiting money from your account. You never need to enter a PIN or scan a QR code to receive money.',
  },
  {
    id: 2,
    topic: 'UPI Fraud',
    question:
      'A buyer on a marketplace sends you a QR code and says "Scan this to receive your ₹2,000 advance." What should you do?',
    options: [
      'Scan it and enter your UPI PIN immediately',
      'Ask them to send a second QR code for verification',
      'Refuse to scan it because scanning a QR with your PIN sends money',
      'Share your UPI PIN in chat instead',
    ],
    correctIndex: 2,
    correctAnswer:
      'Refuse to scan it because scanning a QR with your PIN sends money',
    explanation:
      'Fraudsters send payment QR codes disguised as receive requests. Scanning and entering your PIN transfers money out of your account.',
  },
  {
    id: 3,
    topic: 'UPI Fraud',
    question:
      'Someone claiming to be a customer support agent asks you to install AnyDesk to fix a failed UPI transaction. Why is this dangerous?',
    options: [
      'It slows down your mobile internet connection',
      'It gives them remote screen access to view OTPs and approve transfers',
      'It deletes your saved contacts automatically',
      'It logs you out of your email account',
    ],
    correctIndex: 1,
    correctAnswer:
      'It gives them remote screen access to view OTPs and approve transfers',
    explanation:
      'Screen-sharing apps let scammers watch your screen, read incoming OTPs, and guide or trick you into approving unauthorized UPI transfers.',
  },
  {
    id: 4,
    topic: 'UPI Fraud',
    question:
      'You receive an unexpected UPI "Collect Request" of ₹4,500 labeled "Cashback Claim." What happens if you tap Pay and enter your PIN?',
    options: [
      '₹4,500 is credited to your account',
      '₹4,500 is debited from your account',
      'Your cashback points double',
      'Nothing happens until your bank calls',
    ],
    correctIndex: 1,
    correctAnswer: '₹4,500 is debited from your account',
    explanation:
      'Approving a UPI Collect Request with your PIN authorizes an outgoing payment, not an incoming cashback.',
  },

  // Phishing (4 questions)
  {
    id: 5,
    topic: 'Phishing',
    question:
      'You get an SMS: "Your bank account will be blocked in 2 hours. Click http://bank-kyc-update.xyz to verify." What is the safest action?',
    options: [
      'Click the link and log in quickly',
      'Reply to the SMS with your account number',
      'Ignore the link and check your status inside the official bank app',
      'Forward the link to friends to check if it works',
    ],
    correctIndex: 2,
    correctAnswer:
      'Ignore the link and check your status inside the official bank app',
    explanation:
      'Urgent threats with lookalike URLs are classic phishing tactics. Always open official apps or websites directly rather than tapping SMS links.',
  },
  {
    id: 6,
    topic: 'Phishing',
    question: 'Which detail is a common sign of a phishing email?',
    options: [
      'It addresses you by your full registered name',
      'The sender domain has subtle misspellings like "paypa1-support.com"',
      'It directs you to check messages inside your official app',
      'It never asks for passwords or card details',
    ],
    correctIndex: 1,
    correctAnswer:
      'The sender domain has subtle misspellings like "paypa1-support.com"',
    explanation:
      'Phishers register lookalike domains using swapped letters or numbers to imitate trusted brands.',
  },
  {
    id: 7,
    topic: 'Phishing',
    question:
      'A courier SMS says your parcel is held due to an incomplete address and asks for a ₹15 redelivery fee via a link. What is the risk?',
    options: [
      'Your parcel might arrive one day late',
      'The fake payment page steals your full card details and OTP',
      'The courier will charge ₹15 extra in cash',
      'Your phone battery will drain faster',
    ],
    correctIndex: 1,
    correctAnswer:
      'The fake payment page steals your full card details and OTP',
    explanation:
      'Small-fee delivery phishing tricks victims into entering card numbers, CVVs, and OTPs on cloned pages to drain much larger amounts.',
  },
  {
    id: 8,
    topic: 'Phishing',
    question:
      'What does enabling Two-Factor Authentication (2FA) help prevent even if a phisher steals your password?',
    options: [
      'It automatically refunds lost money',
      'It blocks unauthorized logins that lack the second verification factor',
      'It hides your email address from the internet',
      'It disables all SMS messages on your phone',
    ],
    correctIndex: 1,
    correctAnswer:
      'It blocks unauthorized logins that lack the second verification factor',
    explanation:
      '2FA requires an additional verification step beyond your password, making stolen passwords alone insufficient to access your account.',
  },

  // Fake Jobs (4 questions)
  {
    id: 9,
    topic: 'Fake Jobs',
    question:
      'A recruiter on Telegram offers ₹3,000/day for liking videos but asks for a ₹1,000 "registration fee" first. What is this?',
    options: [
      'A standard corporate background check',
      'A task-based fake job scam',
      'A government skill-training program',
      'A normal freelance tax deduction',
    ],
    correctIndex: 1,
    correctAnswer: 'A task-based fake job scam',
    explanation:
      'Legitimate employers never ask job seekers to pay registration or activation fees to earn money.',
  },
  {
    id: 10,
    topic: 'Fake Jobs',
    question:
      'Why do fake job scammers sometimes pay you a small amount like ₹200 for the first few tasks?',
    options: [
      'To test your bank account speed',
      'To build false trust before demanding larger deposits for "VIP tasks"',
      'Because they are required by labor law',
      'To pay for your internet bill',
    ],
    correctIndex: 1,
    correctAnswer:
      'To build false trust before demanding larger deposits for "VIP tasks"',
    explanation:
      'Initial small payouts are bait to convince victims the scheme is real before trapping them into large prepaid deposits.',
  },
  {
    id: 11,
    topic: 'Fake Jobs',
    question:
      'How can you verify whether a remote job offer from a well-known company is genuine?',
    options: [
      'Pay the requested security deposit and wait for an ID card',
      'Check the company’s official careers website and official email domain',
      'Trust the offer if the recruiter has a company logo as their profile picture',
      'Send your Aadhaar and PAN card immediately to confirm',
    ],
    correctIndex: 1,
    correctAnswer:
      'Check the company’s official careers website and official email domain',
    explanation:
      'Always verify job listings on the company’s official careers portal and ensure emails come from their verified corporate domain.',
  },
  {
    id: 12,
    topic: 'Fake Jobs',
    question:
      'Which red flag strongly indicates a fraudulent recruitment message?',
    options: [
      'A structured multi-round interview on a company portal',
      'An instant job offer with high salary and zero interview',
      'A clear written job description and role requirements',
      'An email from an official corporate HR address',
    ],
    correctIndex: 1,
    correctAnswer: 'An instant job offer with high salary and zero interview',
    explanation:
      'Real companies evaluate candidates before hiring; instant high-paying offers with no interview are classic scam bait.',
  },

  // OTP Theft (4 questions)
  {
    id: 13,
    topic: 'OTP Theft',
    question:
      'A caller claiming to be from your bank says they need your OTP to "cancel a fraudulent transaction." What should you do?',
    options: [
      'Read out the OTP so they can stop the fraud',
      'Hang up immediately—sharing the OTP will authorize the fraud',
      'Text the OTP instead of saying it aloud',
      'Share only the first four digits',
    ],
    correctIndex: 1,
    correctAnswer:
      'Hang up immediately—sharing the OTP will authorize the fraud',
    explanation:
      'Banks never ask for OTPs to cancel transactions. Scammers use that pretext to get the OTP needed to complete a theft.',
  },
  {
    id: 14,
    topic: 'OTP Theft',
    question:
      'Someone messages you saying they accidentally entered your phone number and asks you to forward a 6-digit code you just received. Why should you refuse?',
    options: [
      'Forwarding SMS messages costs extra mobile data',
      'The code could be a password reset or login OTP for your own account',
      'It will erase your SIM card contacts',
      'It changes your phone’s ringtone settings',
    ],
    correctIndex: 1,
    correctAnswer:
      'The code could be a password reset or login OTP for your own account',
    explanation:
      'Attackers trigger a password reset on your account and trick you into forwarding the verification code so they can hijack it.',
  },
  {
    id: 15,
    topic: 'OTP Theft',
    question:
      'Your mobile phone suddenly shows "No Service" for hours while you did not request a SIM change. What might be happening?',
    options: [
      'Your phone screen needs cleaning',
      'A SIM swap attack to intercept your banking OTPs',
      'Your battery is fully charged',
      'Your Wi-Fi router updated automatically',
    ],
    correctIndex: 1,
    correctAnswer: 'A SIM swap attack to intercept your banking OTPs',
    explanation:
      'In a SIM swap attack, scammers transfer your number to their SIM card to receive your SMS OTPs. Contact your telecom provider and bank immediately.',
  },
  {
    id: 16,
    topic: 'OTP Theft',
    question: 'Who is ever authorized to ask for your banking OTP?',
    options: [
      'Your bank branch manager',
      'Cybercrime police over a phone call',
      'Customer care representatives',
      'No one—an OTP is strictly for your personal authorization',
    ],
    correctIndex: 3,
    correctAnswer:
      'No one—an OTP is strictly for your personal authorization',
    explanation:
      'Neither banks, police, nor support agents will ever ask for your OTP. Treat every OTP as a secret key.',
  },

  // Online Shopping Scams (4 questions)
  {
    id: 17,
    topic: 'Online Shopping Scams',
    question:
      'An unfamiliar website advertises a brand-new flagship phone at 75% off, accepting only direct bank transfer. What is the likely risk?',
    options: [
      'It is a clearance sale with guaranteed delivery',
      'It is a fake storefront designed to take your money without shipping',
      'The phone will arrive with a free extended warranty',
      'Bank transfers offer stronger buyer refunds than credit cards',
    ],
    correctIndex: 1,
    correctAnswer:
      'It is a fake storefront designed to take your money without shipping',
    explanation:
      'Unrealistic discounts paired with irreversible payment methods (direct transfer/UPI only) are hallmarks of fake shopping sites.',
  },
  {
    id: 18,
    topic: 'Online Shopping Scams',
    question:
      'When buying from a seller on a classifieds site, why should you keep communication and payment inside the official platform?',
    options: [
      'Official platforms charge higher shipping fees',
      'Moving off-platform removes buyer protection and dispute resolution',
      'Off-platform chats are slower to load',
      'It prevents the seller from seeing your city',
    ],
    correctIndex: 1,
    correctAnswer:
      'Moving off-platform removes buyer protection and dispute resolution',
    explanation:
      'Scammers push buyers to WhatsApp and direct transfers so the marketplace cannot track the transaction or issue refunds.',
  },
  {
    id: 19,
    topic: 'Online Shopping Scams',
    question:
      'Before purchasing from a new online store, which check helps spot a scam website?',
    options: [
      'Checking if the homepage has bright banner images',
      'Checking independent reviews, return policy, and verified contact details',
      'Counting how many products are listed on page one',
      'Seeing if the site loads on mobile data',
    ],
    correctIndex: 1,
    correctAnswer:
      'Checking independent reviews, return policy, and verified contact details',
    explanation:
      'Fake stores often copy product images and lack real customer reviews, physical addresses, or working support channels.',
  },
  {
    id: 20,
    topic: 'Online Shopping Scams',
    question:
      'You ordered an item online, paid via UPI, and the seller blocked you without shipping. What should you do first?',
    options: [
      'Wait six months to see if it arrives',
      'Save all screenshots/transaction IDs, alert your bank, and report on 1930 / cybercrime.gov.in',
      'Create a new account to message the seller again',
      'Delete the payment app immediately',
    ],
    correctIndex: 1,
    correctAnswer:
      'Save all screenshots/transaction IDs, alert your bank, and report on 1930 / cybercrime.gov.in',
    explanation:
      'Quickly preserving evidence, notifying your bank, and reporting to the cybercrime helpline maximizes the chance of freezing the fraudulent funds.',
  },
];

export default QUIZ_QUESTIONS;
