import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

class TransferCalculator extends StatefulWidget {
  const TransferCalculator({super.key});

  @override
  State<TransferCalculator> createState() => _TransferCalculatorState();
}

class _TransferCalculatorState extends State<TransferCalculator> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: AppColors.gray,
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "1 SGD = 0.7771 USD",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
          ),
          const SizedBox(height: AppSizes.md),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.xxl,
              vertical: AppSizes.sm,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.radiusMd),
              border: Border.all(
                color: AppColors.bgGray300,
                width: 0.5,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Includes fees",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(width: AppSizes.xs),
                    const HugeIcon(
                      icon: HugeIcons.strokeRoundedHelpCircle,
                      size: 16,
                      color: AppColors.bgGray500,
                    ),
                  ],
                ),
                Text(
                  "4.06 SGD",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.md),
          PrimaryButton(label: "Send", onPressed: () {})
        ],
      ),
    );
  }
}
