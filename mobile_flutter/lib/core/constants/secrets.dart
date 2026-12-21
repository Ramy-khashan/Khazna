import 'dart:io';

class Secrets {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabaseKey = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');

  /// App build numbers checked against the `app_versions` table.
  /// Bump the platform's number with every store release (1, 2, 3, …).
  static const androidVersion = 1;
  static const iosVersion = 1;

  static String get platform => Platform.isIOS ? 'ios' : 'android';
  static int get appVersion => Platform.isIOS ? iosVersion : androidVersion;

  static void assertConfigured() {
    if (supabaseUrl.isEmpty || supabaseKey.isEmpty) {
      throw StateError(
        'Missing SUPABASE_URL / SUPABASE_PUBLISHABLE_KEY. '
        'Run with --dart-define-from-file=env.json',
      );
    }
    if (!supabaseUrl.startsWith('https://')) {
      throw StateError('SUPABASE_URL must use https://');
    }
  }
}
