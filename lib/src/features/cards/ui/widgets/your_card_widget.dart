import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

class YourCardWidget extends StatelessWidget {
  const YourCardWidget({
    required this.title,
    required this.description,
    required this.priceType,
    required this.image,
    required this.buttonText,
    super.key,
  });

  final String title;
  final String description;
  final String priceType;
  final String image;
  final String buttonText;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: AppColors.gray,
          borderRadius: BorderRadius.circular(AppSizes.md)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSizes.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.toUpperCase(),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: AppSizes.md),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
                const SizedBox(height: AppSizes.lg),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.md,
                    vertical: AppSizes.xs,
                  ),
                  decoration: BoxDecoration(
                      color: AppColors.bgGray200,
                      borderRadius: BorderRadius.circular(AppSizes.md)),
                  child: Text(
                    priceType,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: AppColors.textPrimary),
                  ),
                ),
                const SizedBox(height: AppSizes.xl),
                Image.asset(
                  image,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.md),
          const Divider(
            color: AppColors.bgGray500,
            thickness: 0.2,
          ),
          Padding(
            padding: const EdgeInsets.all(AppSizes.lg),
            child: GestureDetector(
              onTap: () {
                context.push(AppRoutes.orderYourCard);
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    buttonText,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.black,
                        ),
                  ),
                  const SizedBox(width: AppSizes.xs),
                  const HugeIcon(
                    icon: HugeIcons.strokeRoundedArrowRight02,
                    size: 20,
                    color: AppColors.black,
                  ),
                ],
              ),
            ),
          ),
          // const SizedBox(height: AppSizes.sm),
        ],
      ),
    );
  }
}
