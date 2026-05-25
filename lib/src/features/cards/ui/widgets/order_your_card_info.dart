import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

class OrderYourCardInfo extends StatelessWidget {
  const OrderYourCardInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _InfoRow(
          icon: HugeIcons.strokeRoundedShield01,
          title: "A safer way to pay online",
          description:
              "Replace or delete your card details instantly if you're worried about a transaction",
          showTrailingIcon: true,
        ),
        _InfoRow(
          icon: HugeIcons.strokeRoundedShield01,
          title: "A safer way to pay online",
          description:
              "Replace or delete your card details instantly if you're worried about a transaction",
          showTrailingIcon: false,
        ),
        _InfoRow(
          icon: HugeIcons.strokeRoundedShield01,
          title: "A safer way to pay online",
          description:
              "Replace or delete your card details instantly if you're worried about a transaction",
          showTrailingIcon: true,
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final List<List<dynamic>> icon;
  final String title;
  final String description;
  final bool showTrailingIcon;

  const _InfoRow({
    required this.icon,
    required this.title,
    required this.description,
    this.showTrailingIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSizes.sm),
      child: Row(
        children: [
          HugeIcon(
            icon: icon,
            color: AppColors.black,
            size: 20,
          ),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: AppSizes.xs),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          if (showTrailingIcon) ...[
            const SizedBox(width: AppSizes.md),
            const HugeIcon(
              icon: HugeIcons.strokeRoundedHelpCircle,
              color: AppColors.black,
              size: 20,
            ),
          ],
        ],
      ),
    );
  }
}
