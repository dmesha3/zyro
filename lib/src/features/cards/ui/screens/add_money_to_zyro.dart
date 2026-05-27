import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_label_field.dart';
import 'package:zyro/src/core/widgets/app_money_field.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

class AddMoneyToZyro extends StatefulWidget {
  const AddMoneyToZyro({super.key});

  @override
  State<AddMoneyToZyro> createState() => _AddMoneyToZyroState();
}

class _AddMoneyToZyroState extends State<AddMoneyToZyro> {
  String fromCurrency = 'SGD';
  String toCurrency = 'USD';
  final TextEditingController fromController = TextEditingController();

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
                'Add money to your new SDG balance',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: AppSizes.md),
              Text(
                "This means you'll have money in your account to spend as soon as your card arrives.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(),
              ),
              const SizedBox(height: AppSizes.lg),
              const AppLabelField("Amount to add to Zyro"),
              const SizedBox(height: AppSizes.sm),
              AppMoneyField(
                currency: fromCurrency,
                currencies: const ['USD', 'SGD'],
                controller: fromController,
                onChanged: (val) {},
                onCurrencyChanged: (c) {
                  setState(() => fromCurrency = c);
                },
              ),
              const Spacer(),
              PrimaryButton(label: "Continue", onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
