import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/utils/currency_formatter.dart';
import 'package:zyro/src/core/utils/date_formatter.dart';
import 'package:zyro/src/features/home/domain/entities/finance_entities.dart';

// ignore_for_file: deprecated_member_use

class TransactionTile extends StatelessWidget {
  const TransactionTile({required this.transaction, super.key});

  final TransactionItem transaction;

  @override
  Widget build(BuildContext context) {
    final isAdded = transaction.isCredit;
    final icon = isAdded
        ? HugeIcons.strokeRoundedPlusSign
        : HugeIcons.strokeRoundedArrowUp02;
    final subtitle = isAdded ? 'Added' : 'Cancelled';

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.black.withOpacity(0.1),
              width: 1,
            ),
          ),
          child: CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.background,
            child: HugeIcon(
              icon: icon,
              color: AppColors.black,
              size: 20,
            ),
          ),
        ),
        const SizedBox(width: AppSizes.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                transaction.title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
              ),
              Text(
                '$subtitle · ${DateFormatter.day(transaction.date)}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        Text(
          CurrencyFormatter.format(transaction.amount),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isAdded ? AppColors.secondary : AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
        ),
      ],
    );
  }
}
