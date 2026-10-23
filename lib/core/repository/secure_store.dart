import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../constants/storage_key.dart';

class SecureStore {
  static const storage = FlutterSecureStorage(
    aOptions: AndroidOptions(),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
      synchronizable: false,
    ),
  );

  final _values = <String, String>{};

  Future<void> load() async {
    for (final key in [StorageKeys.hideAmounts, StorageKeys.appLock]) {
      final v = await storage.read(key: key);
      if (v != null) _values[key] = v;
    }
  }

  bool getBool(String key, {required bool defaultValue}) {
    final v = _values[key];
    return v == null ? defaultValue : v == 'true';
  }

  Future<void> setBool(String key, bool value) {
    _values[key] = '$value';
    return storage.write(key: key, value: '$value');
  }

  Future<void> clearSession() => storage.delete(key: StorageKeys.session);
}

class SecureSessionStorage extends LocalStorage {
  @override
  Future<void> initialize() async {}

  @override
  Future<bool> hasAccessToken() =>
      SecureStore.storage.containsKey(key: StorageKeys.session);

  @override
  Future<String?> accessToken() =>
      SecureStore.storage.read(key: StorageKeys.session);

  @override
  Future<void> persistSession(String persistSessionString) => SecureStore
      .storage
      .write(key: StorageKeys.session, value: persistSessionString);

  @override
  Future<void> removePersistedSession() =>
      SecureStore.storage.delete(key: StorageKeys.session);
}

class SecurePkceStorage extends GotrueAsyncStorage {
  const SecurePkceStorage();

  @override
  Future<String?> getItem({required String key}) =>
      SecureStore.storage.read(key: '${StorageKeys.pkcePrefix}$key');

  @override
  Future<void> setItem({required String key, required String value}) =>
      SecureStore.storage.write(
        key: '${StorageKeys.pkcePrefix}$key',
        value: value,
      );

  @override
  Future<void> removeItem({required String key}) =>
      SecureStore.storage.delete(key: '${StorageKeys.pkcePrefix}$key');
}
