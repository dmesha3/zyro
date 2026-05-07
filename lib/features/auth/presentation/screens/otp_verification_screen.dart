import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/app/router/app_routes.dart';
import 'package:zyro/core/constants/app_colors.dart';
import 'package:zyro/core/constants/app_spacing.dart';
import 'package:zyro/core/widgets/app_button.dart';
import 'package:zyro/core/widgets/app_text_field.dart';
import 'package:zyro/features/auth/presentation/providers/auth_flow_provider.dart';

class OtpVerificationScreen extends ConsumerStatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  ConsumerState<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends ConsumerState<OtpVerificationScreen> {
  final _otpController = TextEditingController();

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final phoneNumber = ref.watch(authFlowProvider).phoneNumber;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            Text('Verify it is you',
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(
              'We sent a 6-digit code to ${phoneNumber.isEmpty ? 'your phone' : phoneNumber}.',
              style: const TextStyle(color: AppColors.textSecondary, fontSize: 16),
            ),
            const SizedBox(height: 34),
            AppTextField(
              label: 'Verification code',
              hint: '000000',
              controller: _otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              prefixIcon: Icons.sms_rounded,
            ),
            const SizedBox(height: 18),
            AppButton(
              label: 'Verify code',
              icon: Icons.verified_user_rounded,
              onPressed: () {
                ref.read(authFlowProvider.notifier).setOtp(_otpController.text);
                context.go(AppRoutes.pinSetup);
              },
            ),
            const SizedBox(height: 18),
            TextButton(
              onPressed: () {},
              child: const Text('Resend code'),
            ),
          ],
        ),
      ),
    );
  }
}
