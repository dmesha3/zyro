import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/utils/currency_formatter.dart';

// ignore_for_file: deprecated_member_use

class BalanceCard extends StatelessWidget {
  const BalanceCard({
    required this.balance,
    required this.income,
    required this.expense,
    super.key,
  });

  final double balance;
  final double income;
  final double expense;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.xl),
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Total balance',
            style: TextStyle(
                color: AppColors.mutedOnDark, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppSizes.sm),
          Text(
            CurrencyFormatter.format(balance),
            style: const TextStyle(
              color: AppColors.textOnDark,
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: AppSizes.xl),
          Row(
            children: [
              Expanded(child: _BalanceMetric(label: 'Income', amount: income)),
              const SizedBox(width: AppSizes.lg),
              Expanded(
                  child: _BalanceMetric(label: 'Expense', amount: expense)),
            ],
          ),
        ],
      ),
    );
  }
}

class _BalanceMetric extends StatelessWidget {
  const _BalanceMetric({required this.label, required this.amount});

  final String label;
  final double amount;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: AppColors.mutedOnDark)),
            const SizedBox(height: AppSizes.xs),
            Text(
              CurrencyFormatter.compact(amount),
              style: const TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
