import 'package:supabase_flutter/supabase_flutter.dart';

import '../constants/app_strings.dart';
import '../funcations/print_state.dart';

class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

Future<T> guard<T>(Future<T> Function() call) async {
  try {
    return await call();
  } on ApiException {
    rethrow;
  } on AuthException catch (e) {
    printState(e);
    throw ApiException(_authMessage(e.message.toLowerCase()));
  } on StorageException catch (e) {
    printState(e);
    throw const ApiException(AppStrings.errReceipt);
  } catch (e) {
    printState(e);
    throw const ApiException(AppStrings.errGeneric);
  }
}

String _authMessage(String m) {
  if (m.contains('invalid login')) return AppStrings.errInvalidLogin;
  if (m.contains('not confirmed')) return AppStrings.errEmailNotConfirmed;
  if (m.contains('already registered')) return AppStrings.errAlreadyRegistered;
  if (m.contains('rate limit')) return AppStrings.errRateLimit;
  if (m.contains('should be different')) return AppStrings.errSamePassword;
  if (m.contains('weak') || m.contains('pwned')) {
    return AppStrings.errWeakPassword;
  }
  return AppStrings.errAuthGeneric;
}
