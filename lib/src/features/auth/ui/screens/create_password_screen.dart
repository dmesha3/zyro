import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/constants/app_status_type.dart';
import 'package:zyro/src/core/widgets/app_status_page.dart';
import 'package:zyro/src/core/widgets/app_text_field.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

class CreatePasswordScreen extends StatefulWidget {
  const CreatePasswordScreen({super.key});

  @override
  State<CreatePasswordScreen> createState() => _CreatePasswordScreenState();
}

class _CreatePasswordScreenState extends State<CreatePasswordScreen> {
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        leadingType: CustomAppBarLeading.close,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create your password',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: AppSizes.md),
              Text(
                'Choose a password',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.black,
                    ),
              ),
              const SizedBox(height: AppSizes.xs),
              AppTextField(
                label: '',
                controller: _passwordController,
                obscureText: _obscurePassword,
                keyboardType: TextInputType.visiblePassword,
                suffix: IconButton(
                  onPressed: _togglePasswordVisibility,
                  tooltip: _obscurePassword ? 'Show password' : 'Hide password',
                  icon: HugeIcon(
                    icon: _obscurePassword
                        ? HugeIcons.strokeRoundedView
                        : HugeIcons.strokeRoundedViewOff,
                    color: AppColors.black,
                    size: 22,
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.md),
              Text.rich(
                TextSpan(
                  style: Theme.of(context).textTheme.bodyMedium,
                  children: [
                    const TextSpan(
                      text: 'At least ',
                    ),
                    TextSpan(
                      text: '9 characters, ',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                          ),
                    ),
                    const TextSpan(
                      text: 'containing ',
                    ),
                    TextSpan(
                      text: 'a letter ',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                          ),
                    ),
                    const TextSpan(
                      text: 'and ',
                    ),
                    TextSpan(
                      text: 'a number.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSizes.lg),
              const Spacer(),
              PrimaryButton(
                label: 'Done',
                onPressed: () {
                  // context.push(AppRoutes.setupPin);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AppStatusPage(
                          type: AppStatusType.success,
                          title: "Password set",
                          message:
                              "Use this password next time you need to unlock this app",
                          onConfirm: () {
                            context.push(AppRoutes.personalInfoRegistration);
                          }),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _togglePasswordVisibility() {
    setState(() => _obscurePassword = !_obscurePassword);
  }
}
