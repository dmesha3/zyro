import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/features/auth/ui/controllers/auth_flow_controller.dart';
import 'package:zyro/src/features/auth/ui/widgets/number_pad.dart';
import 'package:zyro/src/features/auth/ui/widgets/pin_code_input.dart';

class OtpVerificationScreen extends ConsumerStatefulWidget {
  const OtpVerificationScreen({required this.phoneNumber, super.key});

  final String phoneNumber;

  @override
  ConsumerState<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends ConsumerState<OtpVerificationScreen> {
  String _code = '';

  Future<void> _submit() async {
    await ref
        .read(authFlowControllerProvider.notifier)
        .verifyOtp(widget.phoneNumber, _code);
    if (mounted) context.go(AppRoutes.setupPin);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: AppBar(
          backgroundColor: AppColors.secondary,
          foregroundColor: AppColors.white),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '6-digit code',
                style: TextStyle(
                  color: AppColors.textOnDark,
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: AppSizes.sm),
              Text(
                'Enter the code sent to ${widget.phoneNumber}.',
                style: const TextStyle(color: AppColors.mutedOnDark),
              ),
              const SizedBox(height: AppSizes.xl),
              PinCodeInput(value: _code),
              const Spacer(),
              const Text('Resend code in 00:12',
                  style: TextStyle(color: AppColors.mutedOnDark)),
              NumberPad(
                onNumber: (number) {
                  if (_code.length == 6) return;
                  setState(() => _code += number);
                  if (_code.length == 6) _submit();
                },
                onBackspace: () {
                  if (_code.isEmpty) return;
                  setState(() => _code = _code.substring(0, _code.length - 1));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
