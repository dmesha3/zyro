import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_text_field.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

class RegisterEmailPhoneScreen extends StatefulWidget {
  const RegisterEmailPhoneScreen({super.key});

  @override
  State<RegisterEmailPhoneScreen> createState() =>
      _RegisterEmailPhoneScreenState();
}

class _RegisterEmailPhoneScreenState extends State<RegisterEmailPhoneScreen> {
  late final TextEditingController _emailController;
  late final TapGestureRecognizer _termsRecognizer;
  late final TapGestureRecognizer _privacyRecognizer;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _termsRecognizer = TapGestureRecognizer()..onTap = _openTermsOfUse;
    _privacyRecognizer = TapGestureRecognizer()..onTap = _openPrivacyPolicy;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _termsRecognizer.dispose();
    _privacyRecognizer.dispose();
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
                  'Enter your email address',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: AppSizes.sm),
                Text(
                  'Your email',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSizes.xs),
                AppTextField(
                  label: '',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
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
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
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
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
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
                  onPressed: () {},
                ),
              ],
            )),
      ),
    );
  }

  void _openTermsOfUse() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Terms of Use tapped')),
    );
  }

  void _openPrivacyPolicy() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Privacy Policy tapped')),
    );
  }
}
