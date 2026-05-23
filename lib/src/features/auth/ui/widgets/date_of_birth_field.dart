import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_label_field.dart';
import 'package:zyro/src/core/widgets/app_text_field.dart';

class DateOfBirthField extends StatefulWidget {
  const DateOfBirthField({super.key});

  @override
  State<DateOfBirthField> createState() => _DateOfBirthFieldState();
}

class _DateOfBirthFieldState extends State<DateOfBirthField> {
  late final TextEditingController _dayController;
  late final TextEditingController _yearController;

  @override
  void initState() {
    super.initState();
    _dayController = TextEditingController();
    _yearController = TextEditingController();
  }

  @override
  void dispose() {
    _dayController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              AppTextField(
                label: '',
                controller: _yearController,
                keyboardType: TextInputType.number,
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
              ),
            ],
          ),
        ),
      ],
    );
  }
}
