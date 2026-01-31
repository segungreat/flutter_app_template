import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'storage_service.dart';

/// Secure storage implementation for sensitive data like tokens
/// Uses platform-specific secure storage (Keychain on iOS, KeyStore on Android)
class SecureStorageService implements StorageService {
  late final FlutterSecureStorage _secureStorage;

  @override
  Future<void> init() async {
    _secureStorage = const FlutterSecureStorage(
      aOptions: AndroidOptions(
        encryptedSharedPreferences: true,
      ),
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.first_unlock,
      ),
    );
  }

  @override
  Future<void> setString(String key, String value) async {
    await _secureStorage.write(key: key, value: value);
  }

  @override
  Future<String?> getString(String key) async {
    return await _secureStorage.read(key: key);
  }

  @override
  Future<void> setInt(String key, int value) async {
    await _secureStorage.write(key: key, value: value.toString());
  }

  @override
  Future<int?> getInt(String key) async {
    final value = await _secureStorage.read(key: key);
    return value != null ? int.tryParse(value) : null;
  }

  @override
  Future<void> setDouble(String key, double value) async {
    await _secureStorage.write(key: key, value: value.toString());
  }

  @override
  Future<double?> getDouble(String key) async {
    final value = await _secureStorage.read(key: key);
    return value != null ? double.tryParse(value) : null;
  }

  @override
  Future<void> setBool(String key, bool value) async {
    await _secureStorage.write(key: key, value: value.toString());
  }

  @override
  Future<bool?> getBool(String key) async {
    final value = await _secureStorage.read(key: key);
    return value != null ? value.toLowerCase() == 'true' : null;
  }

  @override
  Future<void> setStringList(String key, List<String> value) async {
    await _secureStorage.write(key: key, value: value.join(','));
  }

  @override
  Future<List<String>?> getStringList(String key) async {
    final value = await _secureStorage.read(key: key);
    return value?.split(',');
  }

  @override
  Future<void> remove(String key) async {
    await _secureStorage.delete(key: key);
  }

  @override
  Future<void> clear() async {
    await _secureStorage.deleteAll();
  }

  @override
  Future<bool> containsKey(String key) async {
    return await _secureStorage.containsKey(key: key);
  }

  @override
  Future<Set<String>> getKeys() async {
    final allData = await _secureStorage.readAll();
    return allData.keys.toSet();
  }
}
