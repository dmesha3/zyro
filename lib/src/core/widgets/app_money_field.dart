import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/hugeicon_close_button.dart';

// TODO: implement error validation for txn less 30

class AppMoneyField extends StatelessWidget {
  const AppMoneyField({
    required this.currency,
    required this.currencies,
    required this.controller,
    required this.onChanged,
    required this.onCurrencyChanged,
    this.title = 'Select Currency',
    this.label = '',
    super.key,
  });

  final String currency;
  final List<String> currencies;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onCurrencyChanged;
  final String title;
  final String label;

  String _flag(String currency) {
    final name = currency == 'SGD' ? 'singapore' : 'usa';
    return 'assets/images/flags/$name.png';
  }

  void _pickCurrency(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSizes.radiusSm),
        ),
      ),
      builder: (sheetContext) {
        return DraggableScrollableSheet(
          initialChildSize: 0.4,
          minChildSize: 0.3,
          maxChildSize: 0.95,
          expand: false,
          builder: (_, scrollController) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.screenPadding,
                  vertical: AppSizes.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HugeIconCloseButton(
                      icon: HugeIcons.strokeRoundedCancel01,
                      tooltip:
                          MaterialLocalizations.of(context).closeButtonTooltip,
                      color: AppColors.textPrimary,
                      size: 22,
                      strokeWidth: 2,
                      onPressed: () => Navigator.maybePop(context),
                    ),
                    const SizedBox(
                      height: AppSizes.lg,
                    ),
                    Text(
                      title,
                      textAlign: TextAlign.start,
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    if (label.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 4),
                        child: Text(
                          label,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: currencies.length,
                        itemBuilder: (_, i) {
                          final c = currencies[i];
                          final selected = c == currency;
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading:
                                Image.asset(_flag(c), width: 28, height: 28),
                            title: Text(c),
                            trailing: selected
                                ? const Icon(Icons.check, size: 20)
                                : null,
                            onTap: () {
                              onCurrencyChanged(c);
                              Navigator.pop(sheetContext);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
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
          suffixIcon: Semantics(
            button: true,
            label: 'Select currency, $currency',
            child: GestureDetector(
              onTap: () => _pickCurrency(context),
              child: ExcludeSemantics(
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
