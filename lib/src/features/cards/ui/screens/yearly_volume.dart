import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_label_field.dart';
import 'package:zyro/src/core/widgets/app_select_field.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

class YearlyVolume extends StatefulWidget {
  const YearlyVolume({super.key});

  @override
  State<YearlyVolume> createState() => _YearlyVolumeState();
}

class _YearlyVolumeState extends State<YearlyVolume> {
  static final _options = [
    'Under \$10,000 USD',
    '\$10,000 – \$50,000 USD',
    '\$50,000 – \$100,000 USD',
    '\$100,000 – \$250,000 USD',
    '\$250,000 – \$500,000 USD',
    '\$500,000 – \$1,000,000 USD',
    'Over \$1,000,000 USD',
  ];

  String? _selectedOption;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: '',
        leadingType: CustomAppBarLeading.back,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "How much do you plan to move with Zyro each year",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: AppSizes.md),
              Text(
                "It's OK to move more or less. This just helps us know what's normal for you.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(),
              ),
              const SizedBox(height: AppSizes.xl),
              const AppLabelField("Yearly volume"),
              const SizedBox(height: AppSizes.xs),
              AppSelectField<String>(
                label: '',
                title: 'Yearly volume',
                items: _options,
                value: _selectedOption,
                displayItem: (c) => c,
                onChanged: (value) => setState(() {
                  _selectedOption = value;
                }),
              ),
              const SizedBox(height: AppSizes.xxl),
              const Spacer(),
              PrimaryButton(
                label: "Continue",
                onPressed: () {
                  context.push(AppRoutes.whatsYourAccountFor);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
