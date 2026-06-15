import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/src/features/auth/data/repositories/auth_repository_provider.dart';

class OtpController {
  OtpController({
    required WidgetRef ref,
    required this.contact,
  }) : _ref = ref;

  final WidgetRef _ref;
  final String contact;

  Future<void> resendOTP(BuildContext context) async {
    try {
      await _ref.read(authRepositoryProvider).requestOtp(contact);
    } catch (_) {}
  }
}
