import 'package:zyro/src/core/data/body_res.dart';
import 'package:zyro/src/core/errors/app_exception.dart';
import 'package:zyro/src/core/network/api_client.dart';
import 'package:zyro/src/core/network/api_endpoints.dart';
import 'package:zyro/src/core/storage/secure_storage_service.dart';
import 'package:zyro/src/features/auth/data/models/contact_exist.dart';
import 'package:zyro/src/features/auth/data/models/login_request.dart';
import 'package:zyro/src/features/auth/domain/entities/auth_session.dart';
import 'package:zyro/src/features/auth/domain/repositories/auth_repository.dart';

class ApiAuthRepository implements AuthRepository {
  const ApiAuthRepository(this._apiClient, this._storage);

  final ApiClient _apiClient;
  final SecureStorageService _storage;

  @override
  Future<BodyRes> existsContact(String contact) async {
    return _apiClient.post(
      ApiEndpoints.exists,
      data: ContactExist(contact: contact).toMap(),
    );
  }

  @override
  Future<BodyRes> requestOtp(String contact) async {
    return await _apiClient.post(
      ApiEndpoints.requestOtp,
      data: ContactExist(contact: contact).toMap(),
    );
  }

  @override
  Future<AuthSession> verifyOtp(String phoneNumber, String otp) async {
    final body = await _apiClient.post(
      ApiEndpoints.verifyOtp,
      data: {'phone': phoneNumber, 'otp': otp},
    );
    final data = body.data!;
    final session = AuthSession(
      accessToken: data['accessToken'] as String,
      refreshToken: data['refreshToken'] as String,
    );
    await _storage.saveTokens(
      accessToken: session.accessToken,
      refreshToken: session.refreshToken,
    );
    return session;
  }

  @override
  Future<AuthSession> login(String contact, String password) async {
    final body = await _apiClient.post(
      ApiEndpoints.login,
      data: LoginRequest(contact: contact, password: password).toMap(),
    );

    if (body.error != null) {
      throw AppException(body.error!.message);
    }

    final data = body.data!;
    final session = AuthSession(
      accessToken: data['access_token'] as String,
      refreshToken: data['refresh_token'] as String,
    );
    await _storage.saveTokens(
      accessToken: session.accessToken,
      refreshToken: session.refreshToken,
    );
    return session;
  }

  @override
  Future<void> setupPin(String pin) async {
    await _apiClient.post(ApiEndpoints.setupPin, data: {'pin': pin});
    await _storage.setPinConfigured(true);
  }

  @override
  Future<AuthSession> loginWithPin(String pin) async {
    final body = await _apiClient.post(
      ApiEndpoints.login,
      data: {'pin': pin},
    );
    final data = body.data!;
    final session = AuthSession(
      accessToken: data['accessToken'] as String,
      refreshToken: data['refreshToken'] as String,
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
