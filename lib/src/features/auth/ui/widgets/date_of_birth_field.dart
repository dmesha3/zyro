import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_label_field.dart';
import 'package:zyro/src/core/widgets/app_text_field.dart';
import 'package:zyro/src/core/widgets/hugeicon_close_button.dart';

class DateOfBirthField extends StatefulWidget {
  const DateOfBirthField({super.key});

  @override
  State<DateOfBirthField> createState() => _DateOfBirthFieldState();
}

class _DateOfBirthFieldState extends State<DateOfBirthField> {
  late final TextEditingController _dayController;
  late final TextEditingController _yearController;
  String? _selectedMonth;

  static const _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  int get _monthIndex => _months.indexOf(_selectedMonth ?? ''); // 0-based

  int _maxDays() {
    final mi = _monthIndex;
    if (mi < 0) return 31;
    if (mi == 1) {
      final y = int.tryParse(_yearController.text);
      if (y != null) {
        final isLeap = (y % 4 == 0 && y % 100 != 0) || (y % 400 == 0);
        return isLeap ? 29 : 28;
      }
      return 29;
    }
    if (mi == 3 || mi == 5 || mi == 8 || mi == 10) return 30;
    return 31;
  }

  void _validateDay() {
    final text = _dayController.text;
    if (text.isEmpty) return;
    final day = int.tryParse(text);
    if (day != null) {
      final max = _maxDays();
      if (day < 1 || day > max) {
        _dayController.text = '';
      }
    }
  }

  void _validateYear() {
    final text = _yearController.text;
    if (text.length != 4) return;
    final y = int.tryParse(text);
    if (y != null) {
      final currentYear = DateTime.now().year;
      if (y < 1900 || y > currentYear) {
        _yearController.text = '';
      }
    }
  }

  void _onYearChanged() {
    _validateYear();
    _validateDay();
  }

  @override
  void initState() {
    super.initState();
    _dayController = TextEditingController();
    _yearController = TextEditingController();
    _yearController.addListener(_onYearChanged);
  }

  @override
  void dispose() {
    _yearController.removeListener(_onYearChanged);
    _dayController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  void _showMonthPicker(BuildContext context) {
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
          minChildSize: 0.2,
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
                    Align(
                      alignment: Alignment.topRight,
                      child: HugeIconCloseButton(
                        icon: HugeIcons.strokeRoundedCancel01,
                        tooltip: MaterialLocalizations.of(context)
                            .closeButtonTooltip,
                        color: AppColors.textPrimary,
                        size: 22,
                        strokeWidth: 2,
                        onPressed: () => Navigator.maybePop(context),
                      ),
                    ),
                    const SizedBox(height: AppSizes.lg),
                    Text(
                      'Month',
                      textAlign: TextAlign.start,
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: AppSizes.sm),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: _months.length,
                        itemBuilder: (_, i) {
                          final month = _months[i];
                          final selected = month == _selectedMonth;
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(month),
                            trailing: selected
                                ? const Icon(Icons.check, size: 20)
                                : null,
                            onTap: () {
                              Navigator.pop(sheetContext);
                              setState(() {
                                _selectedMonth = month;
                                _validateDay();
                              });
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
    const inactiveBorder = OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(
        color: AppColors.black,
        width: 0.6,
      ),
    );
    const activeBorder = OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(
        color: AppColors.black,
        width: 1.4,
      ),
    );

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppLabelField(
                'Day',
                color: AppColors.darkBackground,
                fontWeight: FontWeight.w400,
              ),
              const SizedBox(height: AppSizes.xs),
              AppTextField(
                label: '',
                controller: _dayController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(2),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSizes.md),
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppLabelField(
                'Month',
                color: AppColors.darkBackground,
                fontWeight: FontWeight.w400,
              ),
              const SizedBox(height: AppSizes.xs),
              GestureDetector(
                onTap: () => _showMonthPicker(context),
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: '',
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    labelStyle: const TextStyle(color: AppColors.black),
                    floatingLabelStyle: const TextStyle(color: AppColors.black),
                    filled: false,
                    enabledBorder: inactiveBorder,
                    disabledBorder: inactiveBorder,
                    border: inactiveBorder,
                    focusedBorder: activeBorder,
                    suffixIcon: const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.black,
                    ),
                  ),
                  child: Text(
                    _selectedMonth ?? '',
                    style: const TextStyle(color: AppColors.black),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSizes.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppLabelField(
                'Year',
                color: AppColors.darkBackground,
                fontWeight: FontWeight.w400,
              ),
              const SizedBox(height: AppSizes.xs),
              AppTextField(
                label: '',
                controller: _yearController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
