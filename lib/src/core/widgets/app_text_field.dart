import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.label,
    required this.controller,
    this.hint,
    this.keyboardType,
    this.obscureText = false,
    this.prefixIcon,
    this.prefix,
    this.suffixIcon,
    this.suffix,
    this.inputFormatters,
    this.maxLines = 1,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final String? hint;
  final TextInputType? keyboardType;
  final bool obscureText;
  final IconData? prefixIcon;
  final Widget? prefix;
  final IconData? suffixIcon;
  final Widget? suffix;
  final List<TextInputFormatter>? inputFormatters;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    const borderRadius = BorderRadius.all(
      Radius.circular(AppSizes.radiusSm),
    );
    const inactiveBorder = OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(
        color: AppColors.black,
        width: 0.6,
      ),
    );
    const activeBorder = OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(
        color: AppColors.black,
        width: 1.4,
      ),
    );

    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      maxLines: maxLines,
      inputFormatters: inputFormatters,
      style: const TextStyle(color: AppColors.black),
      cursorColor: AppColors.black,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        labelStyle: const TextStyle(color: AppColors.black),
        floatingLabelStyle: const TextStyle(color: AppColors.black),
        hintStyle: const TextStyle(color: AppColors.black),
        prefixIcon: prefix ??
            (prefixIcon == null
                ? null
                : Icon(
                    prefixIcon,
                    color: AppColors.black,
                  )),
        suffixIcon: suffix ??
            (suffixIcon == null
                ? null
                : Icon(
                    suffixIcon,
                    color: AppColors.black,
                  )),
        filled: false,
        enabledBorder: inactiveBorder,
        disabledBorder: inactiveBorder,
        border: inactiveBorder,
        focusedBorder: activeBorder,
      ),
    );
  }
}
