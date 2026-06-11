import 'package:zyro/src/features/auth/domain/entities/auth_session.dart';

abstract class AuthRepository {
  Future<bool> existsContact(String contact);
  Future<void> requestOtp(String phoneNumber);
  Future<AuthSession> verifyOtp(String phoneNumber, String otp);
  Future<void> setupPin(String pin);
  Future<AuthSession> login(String contact, String password);
  Future<AuthSession> loginWithPin(String pin);
  Future<void> logout();
  Future<bool> hasPin();
  Future<bool> hasCompletedOnboarding();
  Future<void> completeOnboarding();
}
