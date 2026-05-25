import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/features/cards/ui/widgets/order_your_card_info.dart';

class OrderYourCard extends StatelessWidget {
  const OrderYourCard({super.key});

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
                  'Choose your debit card',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: AppSizes.lg),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/images/visa/zyro_visa_green_card.png",
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: AppSizes.lg),
                    Text(
                      "DIGITAL".toUpperCase(),
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: AppSizes.lg),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.md,
                        vertical: AppSizes.xs,
                      ),
                      decoration: BoxDecoration(
                          color: AppColors.bgGray200,
                          borderRadius: BorderRadius.circular(AppSizes.md)),
                      child: Text(
                        "Free",
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: AppColors.textPrimary),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSizes.lg),
                OrderYourCardInfo()
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.bgGray200, width: 0.8),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.screenPadding,
            AppSizes.md,
            AppSizes.screenPadding,
            AppSizes.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Get it instantly",
                  style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: AppSizes.md),
              PrimaryButton(label: "Order your digital card", onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
