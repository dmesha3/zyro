import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/utils/currency_formatter.dart';
import 'package:zyro/src/features/dashboard/domain/entities/finance_entities.dart';

class WalletCard extends StatelessWidget {
  const WalletCard({required this.card, super.key});

  final PaymentCard card;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      padding: const EdgeInsets.all(AppSizes.xl),
      decoration: BoxDecoration(
        color: card.color,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                card.holderName,
                style: const TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text(
                card.brand,
                style: const TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(card.maskedNumber,
              style: const TextStyle(color: AppColors.mutedOnDark)),
          const SizedBox(height: AppSizes.md),
          Text(
            CurrencyFormatter.format(card.balance),
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 24,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
