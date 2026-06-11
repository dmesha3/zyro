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
  Future<bool> existsContact(String contact) async {
    final response = await _apiClient.post(
      ApiEndpoints.exists,
      data: ContactExist(contact: contact).toMap(),
    );
    final data = response.fieldOrNull<Map<String, dynamic>>('data');
    return data?.fieldOrNull<bool>('existing') ?? false;
  }

  @override
  Future<void> requestOtp(String phoneNumber) async {
    await _apiClient.post(
      ApiEndpoints.requestOtp,
      data: {'phone': phoneNumber},
    );
  }

  @override
  Future<AuthSession> verifyOtp(String phoneNumber, String otp) async {
    final response = await _apiClient.post(
      ApiEndpoints.verifyOtp,
      data: {'phone': phoneNumber, 'otp': otp},
    );
    final data = response.field<Map<String, dynamic>>('data');
    final session = AuthSession(
      accessToken: data.field<String>('accessToken'),
      refreshToken: data.field<String>('refreshToken'),
    );
    await _storage.saveTokens(
      accessToken: session.accessToken,
      refreshToken: session.refreshToken,
    );
    return session;
  }

  @override
  Future<AuthSession> login(String contact, String password) async {
    final response = await _apiClient.post(
      ApiEndpoints.login,
      data: LoginRequest(contact: contact, password: password).toMap(),
    );

    final data = response.field<Map<String, dynamic>>('data');
    final session = AuthSession(
      accessToken: data.field<String>('access_token'),
      refreshToken: data.field<String>('refresh_token'),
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
    final response = await _apiClient.post(
      ApiEndpoints.login,
      data: {'pin': pin},
    );
    final data = response.field<Map<String, dynamic>>('data');
    final session = AuthSession(
      accessToken: data.field<String>('accessToken'),
      refreshToken: data.field<String>('refreshToken'),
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
