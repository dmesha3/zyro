import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_label_field.dart';
import 'package:zyro/src/core/widgets/app_text_field.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/core/widgets/primary_response.dart';
import 'package:zyro/src/core/widgets/secondary_button.dart';
import 'package:zyro/src/features/auth/ui/controllers/login_controller.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    final contact = _emailController.text.trim();
    final password = _passwordController.text;
    if (contact.isEmpty || password.isEmpty) return;
    ref.read(loginControllerProvider.notifier).login(contact, password);
  }

  @override
  Widget build(BuildContext context) {
    final loginState = ref.watch(loginControllerProvider);
    final loading = loginState.isLoading;

    ref.listen(loginControllerProvider, (_, next) {
      if (!next.isLoading && !next.hasError && next.hasValue) {
        context.go(AppRoutes.main);
      } else if (next.hasError) {
        showPrimaryResponse(
          context: context,
          title: 'Login Failed',
          message: next.error.toString(),
          primaryLabel: 'Try Again',
          onPrimary: () => Navigator.maybePop(context),
        );
      }
    });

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
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Login",
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: AppSizes.sm),
                      const AppLabelField("Your email"),
                      AppTextField(
                        label: "",
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: AppSizes.xs),
                      const AppLabelField('Password'),
                      const SizedBox(height: AppSizes.xs),
                      AppTextField(
                        label: '',
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        keyboardType: TextInputType.visiblePassword,
                        suffix: IconButton(
                          onPressed: _togglePasswordVisibility,
                          tooltip: _obscurePassword
                              ? 'Show password'
                              : 'Hide password',
                          icon: HugeIcon(
                            icon: _obscurePassword
                                ? HugeIcons.strokeRoundedView
                                : HugeIcons.strokeRoundedViewOff,
                            color: AppColors.black,
                            size: 22,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSizes.xl),
                      PrimaryButton(
                        label: 'Log in',
                        onPressed: loading ? null : _login,
                      ),
                      if (loading)
                        const Padding(
                          padding: EdgeInsets.only(top: AppSizes.sm),
                          child: Center(child: CircularProgressIndicator()),
                        ),
                      const SizedBox(height: AppSizes.sm),
                      Center(
                        child: TextButton(
                          onPressed: () {
                            context.push(AppRoutes.chooseVerificationMethod);
                          },
                          child: Text(
                            "Trouble logging in?",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    color: AppColors.secondary,
                                    decoration: TextDecoration.underline),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.md),
              Center(
                child: Column(
                  children: [
                    Text(
                      "Or log in with",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: AppSizes.sm),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: SecondaryButton(
                            label: '',
                            prefix: Image.asset(
                              'assets/images/sign_with_apple.png',
                              width: 24,
                              height: 24,
                            ),
                            onPressed: () async {},
                          ),
                        ),
                        const SizedBox(width: AppSizes.lg),
                        Expanded(
                          child: SecondaryButton(
                            label: '',
                            prefix: Image.asset(
                              'assets/images/sign_with_facebook.png',
                              width: 24,
                              height: 24,
                              fit: BoxFit.cover,
                            ),
                            onPressed: () async {},
                          ),
                        ),
                        const SizedBox(width: AppSizes.lg),
                        Expanded(
                          child: SecondaryButton(
                            label: '',
                            prefix: Image.asset(
                              'assets/images/sign_with_google.png',
                              width: 24,
                              height: 24,
                            ),
                            onPressed: () async {},
                          ),
                        ),
                      ],
                    )
                  ],
                ),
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
