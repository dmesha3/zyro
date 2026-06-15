import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/features/auth/ui/controllers/otp_controller.dart';

class OtpScreen extends ConsumerStatefulWidget {
  const OtpScreen({
    required this.contact,
    required this.method,
    super.key,
  });

  final String contact;
  final String method;

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  late final TextEditingController _codeController;
  late final OtpController _otpController;
  String _code = '';

  bool get _isEmail => widget.method == 'email';
  bool get _canContinue => _code.length == 6;

  @override
  void initState() {
    super.initState();
    _codeController = TextEditingController();
    _otpController = OtpController(ref: ref, contact: widget.contact);
  }

  @override
  void dispose() {
    super.dispose();
    _codeController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final contactLabel = widget.contact.isEmpty
        ? (_isEmail ? 'your email address' : 'your phone number')
        : widget.contact;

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
                'We just sent you ${_isEmail ? 'an email' : 'an SMS'}',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: AppSizes.sm),
              Text(
                'Enter the 6-digit security code sent to $contactLabel.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSizes.xl),
              PinCodeTextField(
                appContext: context,
                length: 6,
                controller: _codeController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                animationType: AnimationType.fade,
                cursorColor: AppColors.black,
                backgroundColor: Colors.transparent,
                textStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.black,
                      fontWeight: FontWeight.w400,
                    ),
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(AppSizes.radiusSm),
                  fieldHeight: 52,
                  fieldWidth: 46,
                  activeColor: AppColors.black,
                  selectedColor: AppColors.black,
                  inactiveColor: AppColors.black,
                  activeFillColor: AppColors.white,
                  selectedFillColor: AppColors.white,
                  inactiveFillColor: AppColors.white,
                  borderWidth: 1,
                  inactiveBorderWidth: 0.4,
                  activeBorderWidth: 0.4,
                  selectedBorderWidth: 2,
                ),
                enableActiveFill: true,
                onChanged: (value) {
                  setState(() => _code = value);
                },
                onCompleted: (value) {
                  setState(() => _code = value);
                },
              ),
              const SizedBox(height: AppSizes.md),
              Center(
                child: TextButton(
                  onPressed: () => _otpController.resendOTP(context),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.black,
                    textStyle: Theme.of(context).textTheme.bodyMedium,
                  ),
                  child: const Text(
                    'Resend code',
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              PrimaryButton(
                label: 'Done',
                onPressed: _canContinue ? _continue : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _continue() {
    context.push(AppRoutes.createPassword);
  }
}
