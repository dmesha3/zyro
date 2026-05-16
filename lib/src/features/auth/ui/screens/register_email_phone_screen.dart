import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_text_field.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

enum _RegisterOption { email, phone }

class RegisterEmailPhoneScreen extends StatefulWidget {
  const RegisterEmailPhoneScreen({super.key});

  @override
  State<RegisterEmailPhoneScreen> createState() =>
      _RegisterEmailPhoneScreenState();
}

class _RegisterEmailPhoneScreenState extends State<RegisterEmailPhoneScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TapGestureRecognizer _termsRecognizer;
  late final TapGestureRecognizer _privacyRecognizer;
  _RegisterOption _registerOption = _RegisterOption.email;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();
    _termsRecognizer = TapGestureRecognizer()..onTap = _openTermsOfUse;
    _privacyRecognizer = TapGestureRecognizer()..onTap = _openPrivacyPolicy;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    _termsRecognizer.dispose();
    _privacyRecognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEmail = _registerOption == _RegisterOption.email;
    final title =
        isEmail ? 'Enter your email address' : 'Enter your phone number';
    final fieldLabel = isEmail ? 'Your email' : 'Your phone number';
    final controller = isEmail ? _emailController : _phoneController;
    final keyboardType =
        isEmail ? TextInputType.emailAddress : TextInputType.phone;
    final alternateLabel = isEmail ? 'Use phone instead' : 'Use email instead';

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
                title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: AppSizes.sm),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    fieldLabel,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: AppColors.black),
                  ),
                  TextButton(
                    onPressed: _toggleRegisterOption,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.black,
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      textStyle: Theme.of(context).textTheme.bodyMedium,
                    ),
                    child: Text(
                      alternateLabel,
                      style: const TextStyle(
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.xs),
              AppTextField(
                key: ValueKey(_registerOption),
                label: '',
                controller: controller,
                keyboardType: keyboardType,
              ),
              const Spacer(),
              Center(
                child: Text.rich(
                  TextSpan(
                    style: Theme.of(context).textTheme.bodyMedium,
                    children: [
                      const TextSpan(
                        text: 'By registering, you accept our ',
                      ),
                      TextSpan(
                        text: 'Terms of Use',
                        recognizer: _termsRecognizer,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.black,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.black,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      const TextSpan(text: ' and \n'),
                      TextSpan(
                        text: 'Privacy Policy',
                        recognizer: _privacyRecognizer,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.black,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.black,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: AppSizes.sm),
              PrimaryButton(
                label: 'Continue',
                onPressed: () {
                  context.push(
                    AppRoutes.otp,
                    extra: {
                      'contact': controller.text.trim(),
                      'method': isEmail ? 'email' : 'phone',
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openTermsOfUse() {
    context.push(AppRoutes.terms);
  }

  void _openPrivacyPolicy() {
    context.push(AppRoutes.privacy);
  }

  void _toggleRegisterOption() {
    FocusScope.of(context).unfocus();
    setState(() {
      _registerOption = _registerOption == _RegisterOption.email
          ? _RegisterOption.phone
          : _RegisterOption.email;
    });
  }
}
