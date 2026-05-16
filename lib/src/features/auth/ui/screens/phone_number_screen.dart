import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_text_field.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/features/auth/ui/controllers/auth_flow_controller.dart';

class PhoneNumberScreen extends ConsumerStatefulWidget {
  const PhoneNumberScreen({super.key});

  @override
  ConsumerState<PhoneNumberScreen> createState() => _PhoneNumberScreenState();
}

class _PhoneNumberScreenState extends ConsumerState<PhoneNumberScreen> {
  final _phoneController = TextEditingController(text: '+255 ');

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authFlowControllerProvider);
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
                'Enter your number',
                style: TextStyle(
                  color: AppColors.textOnDark,
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: AppSizes.sm),
              const Text(
                'We will send a confirmation code to verify your account.',
                style: TextStyle(color: AppColors.mutedOnDark),
              ),
              const SizedBox(height: AppSizes.xl),
              AppTextField(
                label: 'Mobile number',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                prefixIcon: Icons.phone_rounded,
              ),
              const Spacer(),
              PrimaryButton(
                label: state.isLoading ? 'Sending...' : 'Get code',
                onPressed: state.isLoading
                    ? null
                    : () async {
                        await ref
                            .read(authFlowControllerProvider.notifier)
                            .requestOtp(_phoneController.text);
                        if (context.mounted) {
                          context.go(
                            AppRoutes.otp,
                            extra: {
                              'contact': _phoneController.text.trim(),
                              'method': 'phone',
                            },
                          );
                        }
                      },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
