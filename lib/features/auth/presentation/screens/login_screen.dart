import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/app/router/app_routes.dart';
import 'package:zyro/core/constants/app_colors.dart';
import 'package:zyro/core/constants/app_spacing.dart';
import 'package:zyro/core/widgets/app_button.dart';
import 'package:zyro/core/widgets/app_text_field.dart';
import 'package:zyro/core/widgets/brand_mark.dart';
import 'package:zyro/features/auth/presentation/providers/auth_flow_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _phoneController = TextEditingController(text: '+255 ');

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            const BrandMark(size: 56),
            const SizedBox(height: 34),
            Text('Welcome back',
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            const Text(
              'Enter your mobile number to continue securely.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
            ),
            const SizedBox(height: 34),
            AppTextField(
              label: 'Mobile number',
              hint: '+255 700 000 000',
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              prefixIcon: Icons.phone_rounded,
            ),
            const SizedBox(height: 18),
            AppButton(
              label: 'Continue',
              icon: Icons.arrow_forward_rounded,
              onPressed: () {
                ref
                    .read(authFlowProvider.notifier)
                    .setPhoneNumber(_phoneController.text);
                context.go(AppRoutes.otp);
              },
            ),
            const SizedBox(height: 24),
            const Center(
              child: Text(
                'Protected with device encryption and one-time verification.',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: AppColors.textSecondary, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
