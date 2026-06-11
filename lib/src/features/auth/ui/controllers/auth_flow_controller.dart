import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/features/auth/data/repositories/auth_repository_provider.dart';
import 'package:zyro/src/features/auth/domain/repositories/auth_repository.dart';

final authFlowControllerProvider =
    StateNotifierProvider<AuthFlowController, AsyncValue<void>>((ref) {
  return AuthFlowController(ref.watch(authRepositoryProvider));
});

final initialAuthRouteProvider = FutureProvider<String>((ref) async {
  final repository = ref.watch(authRepositoryProvider);
  final hasPin = await repository.hasPin();
  if (hasPin) return AppRoutes.pinLogin;
  final completedOnboarding = await repository.hasCompletedOnboarding();
  // final completedOnboarding = false;
  return completedOnboarding ? AppRoutes.register : AppRoutes.onboarding;
});

class AuthFlowController extends StateNotifier<AsyncValue<void>> {
  AuthFlowController(this._repository) : super(const AsyncData(null));

  final AuthRepository _repository;

  Future<void> completeOnboarding() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_repository.completeOnboarding);
  }

  Future<void> requestOtp(String phoneNumber) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _repository.requestOtp(phoneNumber));
  }

  Future<void> verifyOtp(String phoneNumber, String otp) async {
    state = const AsyncLoading();
    state =
        await AsyncValue.guard(() => _repository.verifyOtp(phoneNumber, otp));
  }

  Future<void> setupPin(String pin) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _repository.setupPin(pin));
  }

  Future<void> loginWithPin(String pin) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _repository.loginWithPin(pin));
  }
}
