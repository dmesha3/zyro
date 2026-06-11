import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_label_field.dart';
import 'package:zyro/src/core/widgets/app_text_field.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/features/auth/data/repositories/auth_repository_provider.dart';

enum _RegisterOption { email, phone }

class RegisterEmailPhoneScreen extends ConsumerStatefulWidget {
  const RegisterEmailPhoneScreen({super.key});

  @override
  ConsumerState<RegisterEmailPhoneScreen> createState() =>
      _RegisterEmailPhoneScreenState();
}

class _RegisterEmailPhoneScreenState
    extends ConsumerState<RegisterEmailPhoneScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TapGestureRecognizer _termsRecognizer;
  late final TapGestureRecognizer _privacyRecognizer;
  _RegisterOption _registerOption = _RegisterOption.email;
  bool? _existing;
  bool _checking = false;
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController()..addListener(_onContactChanged);
    _phoneController = TextEditingController()..addListener(_onContactChanged);
    _termsRecognizer = TapGestureRecognizer()..onTap = _openTermsOfUse;
    _privacyRecognizer = TapGestureRecognizer()..onTap = _openPrivacyPolicy;
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _emailController.dispose();
    _phoneController.dispose();
    _termsRecognizer.dispose();
    _privacyRecognizer.dispose();
    super.dispose();
  }

  Future<void> _checkContact(String contact) async {
    if (contact.isEmpty) {
      setState(() {
        _existing = null;
        _checking = false;
      });
      return;
    }
    setState(() => _checking = true);
    try {
      final body = await ref.read(authRepositoryProvider).existsContact(contact);
      if (mounted) {
        setState(() {
          _existing = body.data?['existing'] as bool? ?? false;
          _checking = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _existing = null;
          _checking = false;
        });
      }
    }
  }

  void _onContactChanged() {
    _debounceTimer?.cancel();
    final controller =
        _registerOption == _RegisterOption.email
            ? _emailController
            : _phoneController;
    final contact = controller.text.trim();
    if (contact.isEmpty) {
      setState(() {
        _existing = null;
        _checking = false;
      });
      return;
    }
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      _checkContact(contact);
    });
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

    Widget? suffix;
    if (_checking) {
      suffix = const SizedBox(
        width: 20,
        height: 20,
        child: Center(
          child: SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    } else if (_existing == true) {
      suffix = const Icon(Icons.close, color: Colors.red, size: 20);
    } else if (_existing == false) {
      suffix = const Icon(Icons.check, color: Colors.green, size: 20);
    }

    final canContinue = _existing != true;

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
                  AppLabelField(fieldLabel),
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
                suffix: suffix,
              ),
              if (_existing == true)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    'This ${isEmail ? 'email' : 'phone number'} is already registered',
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  ),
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
                onPressed: canContinue
                    ? () {
                        context.push(
                          AppRoutes.otp,
                          extra: {
                            'contact': controller.text.trim(),
                            'method': isEmail ? 'email' : 'phone',
                          },
                        );
                      }
                    : null,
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
    _debounceTimer?.cancel();
    setState(() {
      _registerOption = _registerOption == _RegisterOption.email
          ? _RegisterOption.phone
          : _RegisterOption.email;
      _existing = null;
      _checking = false;
    });
    final controller =
        _registerOption == _RegisterOption.email
            ? _emailController
            : _phoneController;
    if (controller.text.trim().isNotEmpty) {
      _onContactChanged();
    }
  }
}
