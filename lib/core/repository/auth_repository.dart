import 'package:supabase_flutter/supabase_flutter.dart';

import '../constants/app_constant.dart';
import 'api_exception.dart';
import 'secure_store.dart';

class AuthRepository {
  AuthRepository(this._db, this._secure);

  final SupabaseClient _db;
  final SecureStore _secure;

  GoTrueClient get _auth => _db.auth;

  Session? get session => _auth.currentSession;

  String get email => _auth.currentUser?.email ?? '';

  Stream<AuthState> get changes => _auth.onAuthStateChange;

  Future<void> signIn({required String email, required String password}) =>
      guard(() => _auth.signInWithPassword(email: email, password: password));

  Future<bool> signUp({
    required String fullName,
    required String email,
    required String password,
    required String locale,
  }) => guard(() async {
    final res = await _auth.signUp(
      email: email,
      password: password,
      emailRedirectTo: AppConstants.authRedirectUrl,

      data: {'full_name': fullName, 'locale': locale},
    );
    return res.session == null;
  });

  Future<void> resendConfirmation(String email) => guard(
    () => _auth.resend(
      type: OtpType.signup,
      email: email,
      emailRedirectTo: AppConstants.authRedirectUrl,
    ),
  );

  Future<void> sendResetLink(String email) => guard(
    () => _auth.resetPasswordForEmail(
      email,
      redirectTo: AppConstants.authRedirectUrl,
    ),
  );

  Future<void> updatePassword(String password) =>
      guard(() => _auth.updateUser(UserAttributes(password: password)));

  Future<void> signOut({bool everywhere = false}) async {
    try {
      await guard(
        () => _auth.signOut(
          scope: everywhere ? SignOutScope.global : SignOutScope.local,
        ),
      );
    } finally {
      await _secure.clearSession();
    }
  }

  Future<void> deleteAccount() async {
    await guard(() async {
      final uid = _auth.currentUser!.id;
      final bucket = _db.storage.from(AppConstants.receiptsBucket);

      for (var i = 0; i < 100; i++) {
        final files = await bucket.list(path: uid);
        if (files.isEmpty) break;
        await bucket.remove([for (final f in files) '$uid/${f.name}']);
      }
      await _db.rpc<void>('delete_account');
    });
    await signOut();
  }
}
