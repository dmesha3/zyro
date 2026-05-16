import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';

class StepProgressBar extends StatelessWidget {
  const StepProgressBar({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  final int currentStep;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final progress = (currentStep + 1) / totalSteps;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(
        begin: 0,
        end: progress,
      ),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
      builder: (context, animatedValue, child) {
        return LinearProgressIndicator(
          value: animatedValue,
          minHeight: 6,
          borderRadius: BorderRadius.circular(100),
          backgroundColor: AppColors.black.withAlpha((0.05 * 255).toInt()),
          valueColor: const AlwaysStoppedAnimation(
            AppColors.black,
          ),
        );
      },
    );
  }
}
