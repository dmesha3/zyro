import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/features/auth/ui/controllers/auth_flow_controller.dart';
import 'package:zyro/src/features/auth/ui/widgets/number_pad.dart';
import 'package:zyro/src/features/auth/ui/widgets/pin_code_input.dart';

class PinSetupScreen extends ConsumerStatefulWidget {
  const PinSetupScreen({super.key});

  @override
  ConsumerState<PinSetupScreen> createState() => _PinSetupScreenState();
}

class _PinSetupScreenState extends ConsumerState<PinSetupScreen> {
  String _pin = '';

  Future<void> _submit() async {
    await ref.read(authFlowControllerProvider.notifier).setupPin(_pin);
    if (mounted) context.go(AppRoutes.dashboard);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSizes.xxl),
              const Text(
                'Secure your wallet',
                style: TextStyle(
                  color: AppColors.textOnDark,
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: AppSizes.sm),
              const Text('Create a 4-digit PIN for fast access.',
                  style: TextStyle(color: AppColors.mutedOnDark)),
              const SizedBox(height: AppSizes.xl),
              PinCodeInput(value: _pin, length: 4, obscure: true),
              const Spacer(),
              NumberPad(
                onNumber: (number) {
                  if (_pin.length == 4) return;
                  setState(() => _pin += number);
                  if (_pin.length == 4) _submit();
                },
                onBackspace: () {
                  if (_pin.isEmpty) return;
                  setState(() => _pin = _pin.substring(0, _pin.length - 1));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
