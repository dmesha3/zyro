import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_label_field.dart';
import 'package:zyro/src/core/widgets/app_select_field.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

class SourceOfIncome extends StatefulWidget {
  const SourceOfIncome({super.key});

  @override
  State<SourceOfIncome> createState() => _SourceOfIncomeState();
}

class _SourceOfIncomeState extends State<SourceOfIncome> {
  static final _sourceOptions = [
    'Employment',
    'Self-Employment / Freelancing',
    'Investments',
    'Business Ownership',
    'Retirement / Pension',
    'Family Support / Allowance',
    'Government Benefits',
    'Other',
  ];

  static final _incomeOptions = [
    'Under \$10,000 USD',
    '\$10,000 – \$50,000 USD',
    '\$50,000 – \$100,000 USD',
    '\$100,000 – \$250,000 USD',
    '\$250,000 – \$500,000 USD',
    '\$500,000 – \$1,000,000 USD',
    'Over \$1,000,000 USD',
  ];

  String? _selectedSource;
  String? _selectedIncome;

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
                "What's your main source of income?",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: AppSizes.md),
              Text(
                "Asking this is part of how we're regulated, and can help us stop financial crime.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(),
              ),
              const SizedBox(height: AppSizes.xl),
              const AppLabelField("Source of Income"),
              const SizedBox(height: AppSizes.xs),
              AppSelectField<String>(
                label: '',
                title: 'Source of Income',
                items: _sourceOptions,
                value: _selectedSource,
                showSearch: true,
                displayItem: (c) => c,
                onChanged: (value) => setState(() {
                  _selectedSource = value;
                }),
              ),
              const SizedBox(height: AppSizes.md),
              const AppLabelField("Annual Income"),
              const SizedBox(height: AppSizes.xs),
              AppSelectField<String>(
                label: '',
                title: 'Annual Income',
                items: _incomeOptions,
                value: _selectedIncome,
                displayItem: (c) => c,
                onChanged: (value) => setState(() {
                  _selectedIncome = value;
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
