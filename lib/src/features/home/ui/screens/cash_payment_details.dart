import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

class CashPaymentDetails extends StatelessWidget {
  const CashPaymentDetails({super.key});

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
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.bgGray300,
                            width: 1,
                          ),
                        ),
                        child: const HugeIcon(
                          icon: HugeIcons.strokeRoundedPlusSign,
                          color: AppColors.black,
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: AppSizes.xs),
                      Text(
                        "Adding",
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: AppSizes.md),
                      Text(
                        "10,000 TZS",
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      const SizedBox(height: AppSizes.xs),
                      Text(
                        "To your TZS balance",
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSizes.xxl),
                const SizedBox(height: AppSizes.md),
                const Text(
                  "Or manually enter these details into your bank app",
                ),
                const SizedBox(height: AppSizes.xl),
                PrimaryButton(
                  label: "Cancel transfer",
                  onPressed: () {
                    context.push(AppRoutes.customizeYourCard);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
