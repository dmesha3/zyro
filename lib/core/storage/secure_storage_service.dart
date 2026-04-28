import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final secureStorageProvider = Provider<SecureStorageService>((ref) {
  return const SecureStorageService();
});

class SecureStorageService {
  const SecureStorageService();

  static const _storage = FlutterSecureStorage();
  static const _tokenKey = 'auth_token';
  static const _pinConfiguredKey = 'pin_configured';

  Future<void> saveToken(String token) =>
      _storage.write(key: _tokenKey, value: token);

  Future<String?> readToken() => _storage.read(key: _tokenKey);

  Future<void> setPinConfigured() =>
      _storage.write(key: _pinConfiguredKey, value: 'true');

  Future<bool> isPinConfigured() async {
    return await _storage.read(key: _pinConfiguredKey) == 'true';
  }

  Future<void> clear() => _storage.deleteAll();
}
