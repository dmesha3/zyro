import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_segmented_control.dart';
import 'package:zyro/src/features/home/domain/entities/finance_entities.dart';
import 'package:zyro/src/features/home/ui/widgets/payment_details_tracking.dart';

class DetailsUpdates extends StatefulWidget {
  const DetailsUpdates({
    required this.transactions,
    this.onTabChanged,
    super.key,
  });

  final List<TransactionItem> transactions;
  final ValueChanged<int>? onTabChanged;

  @override
  State<DetailsUpdates> createState() => _DetailsUpdatesState();
}

class _DetailsUpdatesState extends State<DetailsUpdates> {
  int _selectedIndex = 0;

  void _onValueChanged(int v) {
    setState(() => _selectedIndex = v);
    widget.onTabChanged?.call(v);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSegmentedControl<int>(
          selectedIndex: _selectedIndex,
          children: {
            0: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                "Details",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: _selectedIndex == 0 ? AppColors.textPrimary : null,
                      fontWeight: _selectedIndex == 0 ? FontWeight.w500 : null,
                    ),
              ),
            ),
            1: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                "Updates",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: _selectedIndex == 1 ? AppColors.textPrimary : null,
                      fontWeight: _selectedIndex == 1 ? FontWeight.w500 : null,
                    ),
              ),
            ),
          },
          onValueChanged: _onValueChanged,
        ),
        const SizedBox(height: AppSizes.lg),
        if (_selectedIndex == 0)
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PaymentDetailsTracking(),
            ],
          )
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Transaction details",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
              const SizedBox(
                height: AppSizes.lg,
              ),
              const _TransactionDetailRow(
                label: "You'll pay",
                value: "10,000 TZS",
              ),
              const SizedBox(
                height: AppSizes.md,
              ),
              const _TransactionDetailRow(
                label: "Zyro's fees",
                value: "0 TZS",
              ),
              const SizedBox(
                height: AppSizes.md,
              ),
              const Divider(),
              const SizedBox(
                height: AppSizes.md,
              ),
              const _TransactionDetailRow(
                label: "Amount to be added",
                value: "10,000 TZS",
                bold: true,
              ),
              const SizedBox(
                height: AppSizes.md,
              ),
              const Divider(),
              const SizedBox(
                height: AppSizes.md,
              ),
              const _TransactionDetailRow(
                label: "Transaction number",
                value: "#134820053829",
              ),
            ],
          ),
      ],
    );
  }
}

class _TransactionDetailRow extends StatelessWidget {
  const _TransactionDetailRow({
    required this.label,
    required this.value,
    this.bold = false,
  });

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context)
              .textTheme
              .bodyLarge
              ?.copyWith(color: AppColors.textSecondary),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
                color: AppColors.textPrimary,
              ),
        ),
      ],
    );
  }
}
