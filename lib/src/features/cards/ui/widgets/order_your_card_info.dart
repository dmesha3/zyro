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
          showTrailingIcon: false,
        ),
        _InfoRow(
          icon: HugeIcons.strokeRoundedInternet,
          title: "A safer way to pay online",
          description:
              "Replace or delete your card details instantly if you're worried about a transaction",
          showTrailingIcon: true,
        ),
        _InfoRow(
          icon: HugeIcons.strokeRoundedWifi02,
          title: "Pay with Apple Pay",
          description: "Add the card to Apple Wallet and spend instantly.",
          showTrailingIcon: false,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: HugeIcon(
              icon: icon,
              color: AppColors.black,
              size: 20,
            ),
          ),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w500),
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
            const Padding(
              padding: EdgeInsets.only(top: 6.0),
              child: HugeIcon(
                icon: HugeIcons.strokeRoundedHelpCircle,
                color: AppColors.black,
                size: 20,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
