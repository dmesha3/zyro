import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

class PaymentMethodInfo extends StatelessWidget {
  const PaymentMethodInfo({this.onTap, super.key});

  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _InfoRow(
          icon: HugeIcons.strokeRoundedBank,
          title: "PayNow",
          description: "0 SGD in total fees, so you send 30 SGD.",
          onTap: onTap != null ? () => onTap!(0) : null,
        ),
        _InfoRow(
          icon: HugeIcons.strokeRoundedBank,
          title: "Linked bank account",
          description: "0.29 SGD in total fees, so you send 30 SGD.",
          onTap: onTap != null ? () => onTap!(1) : null,
        ),
        _InfoRow(
          icon: HugeIcons.strokeRoundedBank,
          title: "Manual bank transfer",
          description: "0.29 SGD in total fees, so you send 30 SGD.",
          onTap: onTap != null ? () => onTap!(2) : null,
        ),
        _InfoRow(
          icon: HugeIcons.strokeRoundedCreditCard,
          title: "Debit card",
          description: "1.50 SGD in total fees, so you send 30.50 SGD.",
          onTap: onTap != null ? () => onTap!(3) : null,
        ),
        _InfoRow(
          icon: HugeIcons.strokeRoundedBank,
          title: "Apple Pay",
          description:
              "With a debit card from your wallet, it's 1.50 SGD in total fees, so you send 30.50 SGD.",
          onTap: onTap != null ? () => onTap!(4) : null,
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final List<List<dynamic>> icon;
  final String title;
  final String description;
  final VoidCallback? onTap;

  const _InfoRow({
    required this.icon,
    required this.title,
    required this.description,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSizes.sm),
      child: InkWell(
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: CircleAvatar(
                backgroundColor: AppColors.gray,
                child: HugeIcon(
                  icon: icon,
                  color: AppColors.black,
                  size: 18,
                ),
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
            if (onTap != null) ...[
              const SizedBox(width: AppSizes.md),
              const Padding(
                padding: EdgeInsets.only(top: 6.0),
                child: HugeIcon(
                  icon: HugeIcons.strokeRoundedArrowRight01,
                  color: AppColors.black,
                  size: 20,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
