import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/src/features/auth/data/repositories/auth_repository_provider.dart';
import 'package:zyro/src/features/auth/domain/entities/auth_session.dart';
import 'package:zyro/src/features/auth/domain/repositories/auth_repository.dart';

final loginControllerProvider =
    StateNotifierProvider<LoginController, AsyncValue<AuthSession?>>((ref) {
  return LoginController(ref.watch(authRepositoryProvider));
});

class LoginController extends StateNotifier<AsyncValue<AuthSession?>> {
  LoginController(this._repository) : super(const AsyncData(null));

  final AuthRepository _repository;

  Future<void> login(String contact, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _repository.login(contact, password));
  }

  void reset() => state = const AsyncData(null);
}
