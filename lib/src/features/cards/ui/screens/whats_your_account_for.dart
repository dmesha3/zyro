import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_label_field.dart';
import 'package:zyro/src/core/widgets/app_select_field.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

class WhatsYourAccountFor extends StatefulWidget {
  const WhatsYourAccountFor({super.key});

  @override
  State<WhatsYourAccountFor> createState() => _WhatsYourAccountForState();
}

class _WhatsYourAccountForState extends State<WhatsYourAccountFor> {
  static final _options = [
    "Sending money to friends or family",
    "Moving savings",
    "General monthly living expenses",
    "Paying for goods or services abroad",
    "Repaying a mortgage, bank loan, or similar",
    "Paying bills like rent or utilities",
    "Receiving a salary"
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
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.screenPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "What's your account for",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: AppSizes.xl),
                const AppLabelField("Select one that fits you best"),
                const SizedBox(height: AppSizes.xs),
                AppSelectField<String>(
                  label: '',
                  title: 'Select one that fits you best',
                  items: _options,
                  value: _selectedOption,
                  displayItem: (c) => c,
                  onChanged: (value) => setState(() {
                    _selectedOption = value;
                  }),
                ),
                const SizedBox(height: AppSizes.xxl),
                PrimaryButton(
                  label: "Submit",
                  onPressed: () {
                    context.push(AppRoutes.whatsYourAccountFor);
                  },
                ),
                const SizedBox(height: AppSizes.md),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
