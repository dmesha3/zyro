import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/features/auth/data/services/biometric_auth_service.dart';
import 'package:zyro/src/features/auth/ui/controllers/auth_flow_controller.dart';
import 'package:zyro/src/features/auth/ui/widgets/number_pad.dart';
import 'package:zyro/src/features/auth/ui/widgets/pin_code_input.dart';

class PinLoginScreen extends ConsumerStatefulWidget {
  const PinLoginScreen({super.key});

  @override
  ConsumerState<PinLoginScreen> createState() => _PinLoginScreenState();
}

class _PinLoginScreenState extends ConsumerState<PinLoginScreen> {
  String _pin = '';

  Future<void> _submit() async {
    await ref.read(authFlowControllerProvider.notifier).loginWithPin(_pin);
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
                'Welcome back',
                style: TextStyle(
                  color: AppColors.textOnDark,
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: AppSizes.sm),
              const Text('Enter your PIN to unlock Zyro.',
                  style: TextStyle(color: AppColors.mutedOnDark)),
              const SizedBox(height: AppSizes.xl),
              PinCodeInput(value: _pin, length: 4, obscure: true),
              const SizedBox(height: AppSizes.lg),
              Center(
                child: IconButton.filledTonal(
                  onPressed: () async {
                    final authenticated = await ref
                        .read(biometricAuthServiceProvider)
                        .authenticate();
                    if (authenticated) {
                      await ref
                          .read(authFlowControllerProvider.notifier)
                          .loginWithPin('biometric');
                      if (!context.mounted) return;
                      context.go(AppRoutes.dashboard);
                    }
                  },
                  icon: const Icon(Icons.fingerprint_rounded),
                ),
              ),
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
