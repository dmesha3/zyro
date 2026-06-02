import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/mixins/keyboard_done_overlay_mixin.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

class AddCashBalanceScreen extends StatefulWidget {
  const AddCashBalanceScreen({super.key});

  @override
  State<AddCashBalanceScreen> createState() => _AddCashBalanceScreenState();
}

class _AddCashBalanceScreenState extends State<AddCashBalanceScreen>
    with KeyboardDoneOverlayMixin {
  final TextEditingController _amountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _amountController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: '',
        leadingType: CustomAppBarLeading.back,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.screenPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "You add",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: AppSizes.lg),
                        TextField(
                          controller: _amountController,
                          focusNode: numericFocusNode,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          inputFormatters: [
                            _ThousandsFormatter(),
                          ],
                          textAlign: TextAlign.end,
                          style: Theme.of(context)
                              .textTheme
                              .headlineLarge
                              ?.copyWith(
                                  fontSize: AppSizes.radius4xl,
                                  fontWeight: FontWeight.w900),
                          decoration: const InputDecoration(
                            hintText: "0.00",
                            hintStyle: TextStyle(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w900,
                            ),
                            contentPadding: EdgeInsets.only(right: AppSizes.xs),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            filled: false,
                          ),
                        ),
                        const SizedBox(height: AppSizes.xxl),
                        const Divider(),
                        const SizedBox(height: AppSizes.xl),
                        _PayNowRow(
                          icon: HugeIcons.strokeRoundedCoinsSwap,
                          label: "You Pay",
                          subtitle: "Total - no fees to pay",
                          amount: _amountController.text,
                        ),
                        const SizedBox(height: AppSizes.xl),
                        const _PayNowRow(
                          icon: HugeIcons.strokeRoundedMoney03,
                          label: "Arrives",
                          subtitle: "Today - in seconds",
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSizes.screenPadding),
                child: PrimaryButton(
                  label: "Continue",
                  onPressed: () {
                    context.push(AppRoutes.payQrCode);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ThousandsFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text.replaceAll(RegExp(r'[^\d.]'), '');
    if (text.isEmpty) return TextEditingValue.empty;

    final dotIndex = text.indexOf('.');
    String intPart;
    String? decPart;

    if (dotIndex == -1) {
      intPart = text;
    } else {
      intPart = text.substring(0, dotIndex);
      decPart = text.substring(dotIndex + 1);
    }

    if (intPart.isEmpty) intPart = '0';
    final buffer = StringBuffer();
    for (var i = 0; i < intPart.length; i++) {
      if (i > 0 && (intPart.length - i) % 3 == 0) buffer.write(',');
      buffer.write(intPart[i]);
    }

    final formatted = buffer.toString();
    final suffix = decPart != null ? '.$decPart' : '';
    final result = '$formatted$suffix';

    final commaCount = formatted.length - intPart.length;
    final cursorPos = newValue.selection.end + commaCount;
    final clamped = cursorPos.clamp(0, result.length);

    return TextEditingValue(
      text: result,
      selection: TextSelection.collapsed(offset: clamped),
    );
  }
}

class _PayNowRow extends StatelessWidget {
  const _PayNowRow({
    required this.icon,
    required this.label,
    required this.subtitle,
    this.amount,
  });

  final List<List<dynamic>> icon;
  final String label;
  final String subtitle;
  final String? amount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.bgGray300,
                  width: 1,
                ),
              ),
              child: HugeIcon(
                icon: icon,
                color: AppColors.bgGray500,
                size: 20,
              ),
            ),
            const SizedBox(width: AppSizes.md),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.bodyMedium),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ],
        ),
        if (amount != null)
          Text(
            amount ?? '',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
      ],
    );
  }
}
