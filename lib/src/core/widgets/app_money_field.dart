import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

class AppMoneyField extends StatelessWidget {
  const AppMoneyField({
    required this.currency,
    required this.currencies,
    required this.controller,
    required this.onChanged,
    required this.onCurrencyChanged,
    this.title = 'Select Currency',
    super.key,
  });

  final String currency;
  final List<String> currencies;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onCurrencyChanged;
  final String title;

  String _flag(String currency) {
    final name = currency == 'SGD' ? 'singapore' : 'usa';
    return 'assets/images/flags/$name.png';
  }

  void _pickCurrency(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(AppSizes.radiusSm)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: AppSizes.md),
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppSizes.sm),
            ...currencies.map(
              (c) => ListTile(
                leading: Image.asset(_flag(c), width: 28, height: 28),
                title: Text(
                  c,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                trailing: c == currency
                    ? const Icon(Icons.check,
                        size: 20, color: AppColors.primary)
                    : null,
                onTap: () {
                  onCurrencyChanged(c);
                  Navigator.pop(ctx);
                },
              ),
            ),
            const SizedBox(height: AppSizes.md),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const borderRadius = BorderRadius.all(
      Radius.circular(AppSizes.radiusSm),
    );
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.softSurface,
        borderRadius: borderRadius,
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
        ],
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 18,
          ),
          hintText: '0.00',
          hintStyle: const TextStyle(color: AppColors.textSecondary),
          suffixIcon: GestureDetector(
            onTap: () => _pickCurrency(context),
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Image.asset(_flag(currency), width: 24, height: 24),
                  const SizedBox(width: AppSizes.xs),
                  Text(
                    currency,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const HugeIcon(
                    icon: HugeIcons.strokeRoundedArrowDown01,
                    size: 16,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
            ),
          ),
          suffixIconConstraints: const BoxConstraints(
            minWidth: 0,
            minHeight: 0,
          ),
        ),
      ),
    );
  }
}
