import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.label,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.icon,
    this.prefix,
    this.suffix,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final IconData? icon;
  final Widget? prefix;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    final leading = prefix ?? (icon == null ? null : Icon(icon, size: 20));

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.primary,
          foregroundColor: textColor ?? AppColors.black,
          disabledBackgroundColor: AppColors.border,
          disabledForegroundColor: AppColors.textSecondary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radius2xl),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
        child: _ButtonContent(
          label: label,
          prefix: leading,
          suffix: suffix,
        ),
      ),
    );
  }
}

class _ButtonContent extends StatelessWidget {
  const _ButtonContent({
    required this.label,
    this.prefix,
    this.suffix,
  });

  final String label;
  final Widget? prefix;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    if (prefix == null && suffix == null) {
      return Text(label);
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (prefix != null) ...[
          prefix!,
          const SizedBox(width: AppSizes.sm),
        ],
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (suffix != null) ...[
          const SizedBox(width: AppSizes.sm),
          suffix!,
        ],
      ],
    );
  }
}
