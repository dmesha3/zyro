import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';

class AppLabelField extends StatelessWidget {
  const AppLabelField(
    this.label, {
    super.key,
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.black,
            fontWeight: FontWeight.w500,
          ),
    );
  }
}
