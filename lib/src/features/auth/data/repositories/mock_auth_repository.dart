import 'package:zyro/src/core/data/body_res.dart';
import 'package:zyro/src/core/storage/secure_storage_service.dart';
import 'package:zyro/src/features/auth/domain/entities/auth_session.dart';
import 'package:zyro/src/features/auth/domain/repositories/auth_repository.dart';

class MockAuthRepository implements AuthRepository {
  const MockAuthRepository(this._storage);

  final SecureStorageService _storage;

  @override
  Future<BodyRes> existsContact(String contact) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return const BodyRes(code: 200, data: {'existing': false});
  }

  @override
  Future<void> requestOtp(String phoneNumber) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
  }

  @override
  Future<AuthSession> verifyOtp(String phoneNumber, String otp) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final session = AuthSession(
      accessToken: 'mock-access-$phoneNumber',
      refreshToken: 'mock-refresh-$phoneNumber',
    );
    await _storage.saveTokens(
      accessToken: session.accessToken,
      refreshToken: session.refreshToken,
    );
    return session;
  }

  @override
  Future<void> setupPin(String pin) async {
    await _storage.setPinConfigured(true);
  }

  @override
  Future<AuthSession> login(String contact, String password) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final session = AuthSession(
      accessToken: 'mock-access-$contact',
      refreshToken: 'mock-refresh-$contact',
    );
    await _storage.saveTokens(
      accessToken: session.accessToken,
      refreshToken: session.refreshToken,
    );
    return session;
  }

  @override
  Future<AuthSession> loginWithPin(String pin) async {
    const session = AuthSession(
      accessToken: 'mock-returning-access',
      refreshToken: 'mock-returning-refresh',
    );
    await _storage.saveTokens(
      accessToken: session.accessToken,
      refreshToken: session.refreshToken,
    );
    return session;
  }

  @override
  Future<void> logout() => _storage.clearAuth();

  @override
  Future<bool> hasPin() => _storage.isPinConfigured();

  @override
  Future<bool> hasCompletedOnboarding() => _storage.isOnboardingComplete();

  @override
  Future<void> completeOnboarding() => _storage.setOnboardingComplete(true);
}
