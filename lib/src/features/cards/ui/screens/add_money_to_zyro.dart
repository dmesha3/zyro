import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_label_field.dart';
import 'package:zyro/src/core/widgets/app_money_field.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/features/cards/ui/widgets/add_payment_method.dart';

class AddMoneyToZyro extends StatefulWidget {
  const AddMoneyToZyro({super.key});

  @override
  State<AddMoneyToZyro> createState() => _AddMoneyToZyroState();
}

class _AddMoneyToZyroState extends State<AddMoneyToZyro> {
  String fromCurrency = 'SGD';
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
                'Add money to your new $fromCurrency balance',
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
              const SizedBox(height: AppSizes.xl),
              const Text("Paying with"),
              const SizedBox(height: AppSizes.md),
              Container(
                padding: const EdgeInsets.all(AppSizes.md),
                decoration: BoxDecoration(
                    color: AppColors.gray,
                    borderRadius: BorderRadius.circular(AppSizes.md)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircleAvatar(
                          backgroundColor: AppColors.bgGray200,
                          child: HugeIcon(
                            icon: HugeIcons.strokeRoundedPlusSign,
                            color: AppColors.black,
                            size: 20,
                          ),
                        ),
                        const SizedBox(
                          width: AppSizes.md,
                        ),
                        Text(
                          "Payment method",
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: AppColors.background,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(AppSizes.radiusSm),
                            ),
                          ),
                          builder: (_) => const AddPaymentMethod(),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                          elevation: 0, backgroundColor: AppColors.bgGray200),
                      child: Text(
                        "Add",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w400),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              PrimaryButton(
                label: "Continue",
                onPressed: () {
                  context.push(AppRoutes.verificationWays);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
