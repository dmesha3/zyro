import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/hugeicon_close_button.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

class TransferCalculator extends StatefulWidget {
  const TransferCalculator({super.key});

  @override
  State<TransferCalculator> createState() => _TransferCalculatorState();
}

class _TransferCalculatorState extends State<TransferCalculator> {
  static const Map<String, double> _rates = {
    'SGD': 1.0,
    'USD': 0.7771,
  };

  final _fromController = TextEditingController();
  final _toController = TextEditingController();

  String _fromCurrency = 'SGD';
  String _toCurrency = 'USD';
  bool _updating = false;

  static const _currencies = ['SGD', 'USD'];

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  double get _rate => _rates[_toCurrency]! / _rates[_fromCurrency]!;

  String _flag(String currency) {
    final name = currency == 'SGD' ? 'singapore' : 'usa';
    return 'assets/images/flags/$name.png';
  }

  void _convert(String source) {
    if (_updating) return;
    _updating = true;
    final amount = double.tryParse(
            source == 'from' ? _fromController.text : _toController.text) ??
        0;
    final target = source == 'from' ? _toController : _fromController;
    final converted = source == 'from' ? amount * _rate : amount / _rate;
    target.text = converted.toStringAsFixed(2);
    _updating = false;
  }

  void _swap() {
    setState(() {
      final temp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = temp;
      final amount = double.tryParse(_fromController.text) ?? 0;
      _toController.text = (amount * _rate).toStringAsFixed(2);
    });
  }

  void _pickCurrency(bool isFrom) {
    final current = isFrom ? _fromCurrency : _toCurrency;
    final title = isFrom ? 'From Currency' : 'To Currency';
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
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: _currencies.length,
                        itemBuilder: (_, i) {
                          final c = _currencies[i];
                          final selected = c == current;
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading:
                                Image.asset(_flag(c), width: 28, height: 28),
                            title: Text(c),
                            trailing: selected
                                ? const Icon(Icons.check, size: 20)
                                : null,
                            onTap: () {
                              setState(() {
                                if (isFrom) {
                                  _fromCurrency = c;
                                } else {
                                  _toCurrency = c;
                                }
                                final amount =
                                    double.tryParse(_fromController.text) ?? 0;
                                _toController.text =
                                    (amount * _rate).toStringAsFixed(2);
                              });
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

  Widget _buildInput({
    required String currency,
    required TextEditingController controller,
    required ValueChanged<String> onChanged,
    required bool isFrom,
  }) {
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
              onTap: () => _pickCurrency(isFrom),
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

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: AppColors.gray,
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '1 $_fromCurrency = ${_rate.toStringAsFixed(4)} $_toCurrency',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
          ),
          const SizedBox(height: AppSizes.md),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Column(
                children: [
                  _buildInput(
                    currency: _fromCurrency,
                    controller: _fromController,
                    onChanged: (v) => _convert('from'),
                    isFrom: true,
                  ),
                  const SizedBox(height: AppSizes.sm),
                  _buildInput(
                    currency: _toCurrency,
                    controller: _toController,
                    onChanged: (v) => _convert('to'),
                    isFrom: false,
                  ),
                ],
              ),
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                bottom: 0,
                child: Center(
                  child: GestureDetector(
                    onTap: _swap,
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundColor: AppColors.gray,
                      child: HugeIcon(
                        icon: HugeIcons.strokeRoundedArrowDataTransferVertical,
                        color: AppColors.textPrimary,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.md),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.xxl,
              vertical: AppSizes.sm,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.radiusMd),
              border: Border.all(
                color: AppColors.bgGray300,
                width: 0.5,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Includes fees',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(width: AppSizes.xs),
                    const HugeIcon(
                      icon: HugeIcons.strokeRoundedHelpCircle,
                      size: 16,
                      color: AppColors.bgGray500,
                    ),
                  ],
                ),
                Text(
                  '4.06 $_fromCurrency',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.md),
          PrimaryButton(label: 'Send', onPressed: () {})
        ],
      ),
    );
  }
}
