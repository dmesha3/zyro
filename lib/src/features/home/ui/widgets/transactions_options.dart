import 'package:custom_sliding_segmented_control/custom_sliding_segmented_control.dart';
import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/features/home/domain/entities/finance_entities.dart';
import 'package:zyro/src/features/home/ui/widgets/transaction_tile.dart';

class TransactionsOptions extends StatefulWidget {
  const TransactionsOptions({
    required this.transactions,
    super.key,
  });

  final List<TransactionItem> transactions;

  @override
  State<TransactionsOptions> createState() => _TransactionsOptionsState();
}

class _TransactionsOptionsState extends State<TransactionsOptions> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomSlidingSegmentedControl<int>(
          initialValue: _selectedIndex,
          children: {
            0: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                "Transactions",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: _selectedIndex == 0 ? AppColors.textPrimary : null,
                      fontWeight: _selectedIndex == 0 ? FontWeight.w500 : null,
                    ),
              ),
            ),
            1: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                "Options",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: _selectedIndex == 1 ? AppColors.textPrimary : null,
                      fontWeight: _selectedIndex == 1 ? FontWeight.w500 : null,
                    ),
              ),
            ),
          },
          decoration: const BoxDecoration(
            color: AppColors.bgGray100,
            borderRadius: BorderRadius.all(Radius.circular(AppSizes.radiusXl)),
          ),
          thumbDecoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.all(Radius.circular(AppSizes.radiusXl)),
          ),
          isStretch: true,
          height: 40,
          innerPadding: const EdgeInsets.all(AppSizes.xs),
          onValueChanged: (v) => setState(() => _selectedIndex = v),
        ),
        const SizedBox(height: AppSizes.lg),
        if (_selectedIndex == 0)
          for (final t in widget.transactions)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSizes.md),
              child: TransactionTile(transaction: t),
            )
        else
          const Center(child: Text("Options coming soon")),
      ],
    );
  }
}
