import 'package:custom_sliding_segmented_control/custom_sliding_segmented_control.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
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
          Column(
            children: [
              _OptionTile(
                icon: HugeIcons.strokeRoundedMoney01,
                title: "Earn a return",
                description: "Earn up to 3.7% interest p.a. on your cash",
                onTap: () {},
              ),
              const SizedBox(height: AppSizes.md),
              _OptionTile(
                icon: HugeIcons.strokeRoundedMoneyExchange01,
                title: "Auto conversion",
                description: "Set a rule to automatically convert currencies",
                onTap: () {},
              ),
            ],
          ),
      ],
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  final List<List<dynamic>> icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DottedBorder(
        color: AppColors.black.withOpacity(0.2),
        strokeWidth: 1.5,
        dashPattern: const [5, 4],
        borderType: BorderType.RRect,
        radius: const Radius.circular(AppSizes.radiusMd),
        child: Container(
          padding: const EdgeInsets.all(AppSizes.md),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.textPrimary.withOpacity(0.2),
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: HugeIcon(
                    icon: icon,
                    color: AppColors.textPrimary.withOpacity(0.5),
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
                      title,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textPrimary.withOpacity(0.5),
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSizes.sm),
              const HugeIcon(
                icon: HugeIcons.strokeRoundedArrowRight01,
                color: AppColors.textPrimary,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
