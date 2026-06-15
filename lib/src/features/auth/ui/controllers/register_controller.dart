import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/features/auth/data/repositories/auth_repository_provider.dart';

enum RegisterOption { email, phone }

class RegisterController {
  RegisterController({
    required WidgetRef ref,
    required VoidCallback onChanged,
  })  : _ref = ref,
        _onChanged = onChanged;

  final WidgetRef _ref;
  final VoidCallback _onChanged;

  late final TextEditingController emailController;
  late final TextEditingController phoneController;
  RegisterOption registerOption = RegisterOption.email;
  bool? existing;
  bool checking = false;
  Timer? debounceTimer;

  void init() {
    emailController = TextEditingController()..addListener(onContactChanged);
    phoneController = TextEditingController()..addListener(onContactChanged);
  }

  void dispose() {
    debounceTimer?.cancel();
    emailController.dispose();
    phoneController.dispose();
  }

  Future<void> checkContact(String contact) async {
    if (contact.isEmpty) {
      existing = null;
      checking = false;
      _onChanged();
      return;
    }
    checking = true;
    _onChanged();
    try {
      final body =
          await _ref.read(authRepositoryProvider).existsContact(contact);
      existing = body.data?['existing'] as bool? ?? false;
    } catch (_) {
      existing = null;
    }
    checking = false;
    _onChanged();
  }

  Future<void> requestOTP(BuildContext context) async {
    final contact = _currentController.text.trim();

    if (contact.isEmpty) return;
    try {
      await _ref.read(authRepositoryProvider).requestOtp(contact);
      if (!context.mounted) return;
      context.push(
        AppRoutes.otp,
        extra: {
          'contact': contact,
          'method': registerOption == RegisterOption.email ? 'email' : 'phone',
        },
      );
    } catch (_) {}
  }

  void onContactChanged() {
    debounceTimer?.cancel();
    final controller = _currentController;
    final contact = controller.text.trim();
    if (contact.isEmpty) {
      existing = null;
      checking = false;
      _onChanged();
      return;
    }
    debounceTimer = Timer(const Duration(milliseconds: 500), () {
      checkContact(contact);
    });
  }

  void toggleRegisterOption(BuildContext context) {
    FocusScope.of(context).unfocus();
    debounceTimer?.cancel();
    registerOption = registerOption == RegisterOption.email
        ? RegisterOption.phone
        : RegisterOption.email;
    existing = null;
    checking = false;
    _onChanged();
    if (_currentController.text.trim().isNotEmpty) {
      onContactChanged();
    }
  }

  TextEditingController get _currentController =>
      registerOption == RegisterOption.email
          ? emailController
          : phoneController;
}
