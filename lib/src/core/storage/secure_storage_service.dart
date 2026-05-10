import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final secureStorageProvider = Provider<SecureStorageService>((ref) {
  return const SecureStorageService();
});

class SecureStorageService {
  const SecureStorageService();

  static const _storage = FlutterSecureStorage();
  static const _accessTokenKey = 'zyro_access_token';
  static const _refreshTokenKey = 'zyro_refresh_token';
  static const _pinConfiguredKey = 'zyro_pin_configured';
  static const _onboardingCompleteKey = 'zyro_onboarding_complete';

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _storage.write(key: _accessTokenKey, value: accessToken);
    await _storage.write(key: _refreshTokenKey, value: refreshToken);
  }

  Future<String?> readAccessToken() => _storage.read(key: _accessTokenKey);

  Future<String?> readRefreshToken() => _storage.read(key: _refreshTokenKey);

  Future<void> setPinConfigured(bool value) =>
      _storage.write(key: _pinConfiguredKey, value: value.toString());

  Future<bool> isPinConfigured() async =>
      await _storage.read(key: _pinConfiguredKey) == 'true';

  Future<void> setOnboardingComplete(bool value) =>
      _storage.write(key: _onboardingCompleteKey, value: value.toString());

  Future<bool> isOnboardingComplete() async =>
      await _storage.read(key: _onboardingCompleteKey) == 'true';

  Future<void> clearAuth() async {
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _refreshTokenKey);
    await _storage.delete(key: _pinConfiguredKey);
  }
}
