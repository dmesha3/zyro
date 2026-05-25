import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

class YourCardWidget extends StatelessWidget {
  const YourCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
          color: AppColors.gray,
          borderRadius: BorderRadius.circular(AppSizes.md)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "DIGITAL".toUpperCase(),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: AppSizes.sm),
          Text(
            "A card that lives online and works everywhere. Easy, secure, and always on hand.",
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.bgGray500,
                ),
          ),
          Container(
            child: Text(
              "Free",
            ),
          ),
          const SizedBox(height: AppSizes.xl),
          Image.asset(
            "assets/images/visa/zyro_visa_green_card.png",
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
