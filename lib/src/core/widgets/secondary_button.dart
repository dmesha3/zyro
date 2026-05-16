import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.prefix,
    this.suffix,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Widget? prefix;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    final leading = prefix ?? (icon == null ? null : Icon(icon, size: 18));

    return SizedBox(
      width: double.infinity,
      height: 54,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.secondary,
          side: const BorderSide(color: AppColors.secondary),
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
