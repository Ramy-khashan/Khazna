class AppConstants {
  static const String appName = 'خزنة';

  static const String appLogoImage = 'assets/branding/logo.png';
  static const String authRedirectUrl =
      'com.ramykhashan.khazna://login-callback';

  static const String androidStoreUrl =
      'https://play.google.com/store/apps/details?id=com.ramykhashan.khazna';
  // TODO: set the App Store id once the iOS app is created.
  static const String iosStoreUrl = 'https://apps.apple.com/app/id0000000000';

  static const String receiptsBucket = 'receipts';
  static const int maxReceiptBytes = 10 * 1024 * 1024;
  static const Set<String> allowedReceiptMime = {
    'image/jpeg',
    'image/png',
    'image/webp',
    'image/heic',
    'application/pdf',
  };

  static const List<String> currencies = [
    'EGP',
    'USD',
    'EUR',
    'SAR',
    'AED',
    'KWD',
  ];

  static const List<String> categoryPalette = [
    '#16324F',
    '#3B82A0',
    '#16A34A',
    '#F97316',
    '#A855F7',
    '#EF4444',
    '#EAB308',
    '#64748B',
  ];

  static const Duration lockGrace = Duration(seconds: 30);
}
