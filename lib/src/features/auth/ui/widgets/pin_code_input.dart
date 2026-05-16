import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

// ignore_for_file: deprecated_member_use

class PinCodeInput extends StatelessWidget {
  const PinCodeInput({
    required this.value,
    this.length = 6,
    this.obscure = false,
    super.key,
  });

  final String value;
  final int length;
  final bool obscure;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(length, (index) {
        final hasValue = index < value.length;
        return Container(
          width: 44,
          height: 52,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.04),
            borderRadius: BorderRadius.circular(AppSizes.radiusMd),
            border: Border.all(
              color:
                  hasValue ? AppColors.primary : Colors.white.withOpacity(0.16),
            ),
          ),
          child: Text(
            hasValue ? (obscure ? '•' : value[index]) : '',
            style: const TextStyle(
              color: AppColors.textOnDark,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
        );
      }),
    );
  }
}
