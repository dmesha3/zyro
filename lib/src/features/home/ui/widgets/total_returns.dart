import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

class TotalReturns extends StatelessWidget {
  const TotalReturns({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Total returns",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
        const SizedBox(
          height: AppSizes.sm,
        ),
        Container(
          padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.radius3xl, vertical: AppSizes.xl),
          decoration: BoxDecoration(
              color: AppColors.gray,
              borderRadius: BorderRadius.circular(AppSizes.radiusMd)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  const Text("Interest"),
                  Text(
                    "0.00 SGD",
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.w500),
                  )
                ],
              ),
              Column(
                children: [
                  const Text("Stocks"),
                  Text(
                    "0.00 SGD",
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ],
          ),
        )
      ],
    );
  }
}
