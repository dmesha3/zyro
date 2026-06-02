import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

class CashInterestTotalBalance extends StatelessWidget {
  const CashInterestTotalBalance({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.secondary.withOpacity(0.8),
                      width: 1,
                    ),
                  ),
                  child: const HugeIcon(
                    icon: HugeIcons.strokeRoundedCoinsSwap,
                    color: AppColors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(
                  width: AppSizes.md,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Interest",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    Text(
                      "99.14 SGD",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ],
            ),
            const HugeIcon(
              icon: HugeIcons.strokeRoundedArrowRight01,
              color: AppColors.bgGray500,
              size: 20,
            ),
          ],
        ),
        const SizedBox(
          height: AppSizes.xl,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.bgGray300,
                      width: 1,
                    ),
                  ),
                  child: const HugeIcon(
                    icon: HugeIcons.strokeRoundedMoney03,
                    color: AppColors.bgGray500,
                    size: 20,
                  ),
                ),
                const SizedBox(
                  width: AppSizes.md,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Cash",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    Text(
                      "30.00 SGD",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ],
            ),
            const HugeIcon(
              icon: HugeIcons.strokeRoundedArrowRight01,
              color: AppColors.bgGray500,
              size: 20,
            ),
          ],
        ),
      ],
    );
  }
}
