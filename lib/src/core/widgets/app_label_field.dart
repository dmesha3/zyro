import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';

class AppLabelField extends StatelessWidget {
  const AppLabelField(
    this.label, {
    this.color,
    this.fontWeight,
    super.key,
  });

  final String label;
  final Color? color;
  final FontWeight? fontWeight;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: color ?? AppColors.black,
            fontWeight: fontWeight ?? FontWeight.w500,
          ),
    );
  }
}
