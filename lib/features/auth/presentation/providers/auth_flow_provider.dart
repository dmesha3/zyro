import 'package:flutter_riverpod/flutter_riverpod.dart';

final authFlowProvider =
    StateNotifierProvider<AuthFlowController, AuthFlowState>((ref) {
  return AuthFlowController();
});

class AuthFlowState {
  const AuthFlowState({
    this.phoneNumber = '',
    this.otp = '',
    this.pin = '',
    this.isLoading = false,
  });

  final String phoneNumber;
  final String otp;
  final String pin;
  final bool isLoading;

  AuthFlowState copyWith({
    String? phoneNumber,
    String? otp,
    String? pin,
    bool? isLoading,
  }) {
    return AuthFlowState(
      phoneNumber: phoneNumber ?? this.phoneNumber,
      otp: otp ?? this.otp,
      pin: pin ?? this.pin,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class AuthFlowController extends StateNotifier<AuthFlowState> {
  AuthFlowController() : super(const AuthFlowState());

  void setPhoneNumber(String phoneNumber) {
    state = state.copyWith(phoneNumber: phoneNumber);
  }

  void setOtp(String otp) {
    state = state.copyWith(otp: otp);
  }

  void setPin(String pin) {
    state = state.copyWith(pin: pin);
  }
}
