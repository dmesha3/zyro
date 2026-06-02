import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/mixins/keyboard_done_overlay_mixin.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';

class AddCashBalance extends StatefulWidget {
  const AddCashBalance({super.key});

  @override
  State<AddCashBalance> createState() => _AddCashBalanceState();
}

class _AddCashBalanceState extends State<AddCashBalance>
    with KeyboardDoneOverlayMixin {
  final TextEditingController _amountController = TextEditingController();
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
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      _ThousandsFormatter(),
                    ],
                    textAlign: TextAlign.end,
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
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
                ],
              ),
            ),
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
