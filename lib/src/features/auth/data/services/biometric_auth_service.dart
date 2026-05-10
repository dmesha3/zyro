import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';

final biometricAuthServiceProvider = Provider<BiometricAuthService>((ref) {
  return BiometricAuthService(LocalAuthentication());
});

class BiometricAuthService {
  const BiometricAuthService(this._localAuthentication);

  final LocalAuthentication _localAuthentication;

  Future<bool> canAuthenticate() async {
    return await _localAuthentication.canCheckBiometrics ||
        await _localAuthentication.isDeviceSupported();
  }

  Future<bool> authenticate() async {
    if (!await canAuthenticate()) return false;
    return _localAuthentication.authenticate(
      localizedReason: 'Unlock your Zyro wallet',
      options: const AuthenticationOptions(biometricOnly: true),
    );
  }
}
