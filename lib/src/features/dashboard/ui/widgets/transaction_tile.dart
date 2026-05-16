import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/utils/currency_formatter.dart';
import 'package:zyro/src/core/utils/date_formatter.dart';
import 'package:zyro/src/features/dashboard/domain/entities/finance_entities.dart';

// ignore_for_file: deprecated_member_use

class TransactionTile extends StatelessWidget {
  const TransactionTile({required this.transaction, super.key});

  final TransactionItem transaction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: transaction.isCredit
              ? AppColors.primary.withOpacity(0.25)
              : AppColors.softSurface,
          child: Icon(transaction.icon, color: AppColors.primary),
        ),
        const SizedBox(width: AppSizes.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(transaction.title,
                  style: const TextStyle(fontWeight: FontWeight.w800)),
              Text(
                '${transaction.subtitle} · ${DateFormatter.short(transaction.date)}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        Text(
          CurrencyFormatter.format(transaction.amount),
          style: TextStyle(
            color: transaction.isCredit
                ? AppColors.success
                : AppColors.textPrimary,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}
