import 'package:custom_sliding_segmented_control/custom_sliding_segmented_control.dart';
import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

class AppSegmentedControl<T> extends StatelessWidget {
  const AppSegmentedControl({
    required this.selectedIndex,
    required this.children,
    required this.onValueChanged,
    super.key,
  });

  final T selectedIndex;
  final Map<T, Widget> children;
  final void Function(T) onValueChanged;

  @override
  Widget build(BuildContext context) {
    return CustomSlidingSegmentedControl<T>(
      initialValue: selectedIndex,
      children: children,
      decoration: const BoxDecoration(
        color: AppColors.bgGray100,
        borderRadius: BorderRadius.all(Radius.circular(AppSizes.radiusXl)),
      ),
      thumbDecoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.all(Radius.circular(AppSizes.radiusXl)),
      ),
      isStretch: true,
      height: 40,
      innerPadding: const EdgeInsets.all(AppSizes.xs),
      onValueChanged: onValueChanged,
    );
  }
}
