import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_label_field.dart';
import 'package:zyro/src/core/widgets/app_text_field.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

class PayWithNewCard extends StatefulWidget {
  const PayWithNewCard({super.key});

  @override
  State<PayWithNewCard> createState() => _PayWithNewCardState();
}

class _PayWithNewCardState extends State<PayWithNewCard> {
  final _cardNumberController = TextEditingController();
  final _expiryMMController = TextEditingController();
  final _expiryYYController = TextEditingController();
  final _securityCodeController = TextEditingController();
  bool _saveCard = false;

  @override
  void dispose() {
    _cardNumberController.dispose();
    _expiryMMController.dispose();
    _expiryYYController.dispose();
    _securityCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: '',
        leadingType: CustomAppBarLeading.back,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Pay with a new card",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: AppSizes.md),
              Text(
                "We accept Visa, Mastercard and Maestro.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(),
              ),
              const SizedBox(height: AppSizes.xl),
              const AppLabelField("Card Number"),
              const SizedBox(height: AppSizes.xs),
              AppTextField(
                label: "",
                controller: _cardNumberController,
                keyboardType: TextInputType.number,
                prefix: const CircleAvatar(
                  backgroundColor: Colors.transparent,
                  child: HugeIcon(
                    icon: HugeIcons.strokeRoundedCreditCard,
                    color: AppColors.textPrimary,
                    size: 20,
                  ),
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(16),
                  _CardNumberFormatter(),
                ],
              ),
              const SizedBox(height: AppSizes.sm),
              Row(
                children: [
                  const AppLabelField(
                    "Save this card for future payments",
                  ),
                  const Spacer(),
                  Switch(
                    value: _saveCard,
                    onChanged: (v) => setState(() => _saveCard = v),
                    activeColor: AppColors.white,
                    activeTrackColor: AppColors.black,
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.md),
              const AppLabelField("Expiry date"),
              const SizedBox(height: AppSizes.xs),
              Row(
                children: [
                  SizedBox(
                    width: 96,
                    child: AppTextField(
                      label: "",
                      controller: _expiryMMController,
                      hint: "MM",
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(2),
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: AppSizes.lg,
                  ),
                  SizedBox(
                    width: 96,
                    child: AppTextField(
                      label: "",
                      controller: _expiryYYController,
                      hint: "YY",
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(2),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.md),
              const AppLabelField("Security code"),
              const SizedBox(height: AppSizes.xs),
              SizedBox(
                width: 140,
                child: AppTextField(
                  label: "",
                  controller: _securityCodeController,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  suffix: const CircleAvatar(
                    backgroundColor: Colors.transparent,
                    child: HugeIcon(
                      icon: HugeIcons.strokeRoundedHelpCircle,
                      color: AppColors.textSecondary,
                      size: 20,
                    ),
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(4),
                  ],
                ),
              ),
              const SizedBox(height: AppSizes.xxl),
              const Spacer(),
              PrimaryButton(
                label: "Continue",
                onPressed: () {
                  context.pushReplacement(AppRoutes.main);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(' ', '');
    if (digits.length > 16) return oldValue;

    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(digits[i]);
    }

    final formatted = buffer.toString();
    final cursorOffset = newValue.selection.baseOffset +
        (formatted.length - newValue.text.length);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(
        offset: cursorOffset.clamp(0, formatted.length),
      ),
    );
  }
}
