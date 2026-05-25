import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/features/cards/ui/widgets/order_your_card_info.dart';

class OrderYourCard extends StatefulWidget {
  const OrderYourCard({super.key});

  @override
  State<OrderYourCard> createState() => _OrderYourCardState();
}

class _OrderYourCardState extends State<OrderYourCard> {
  late final TapGestureRecognizer _termsRecognizer;
  late final TapGestureRecognizer _privacyRecognizer;

  @override
  void initState() {
    super.initState();
    _termsRecognizer = TapGestureRecognizer()..onTap = _openTermsOfUse;
    _privacyRecognizer = TapGestureRecognizer()..onTap = _openPrivacyPolicy;
  }

  @override
  void dispose() {
    _termsRecognizer.dispose();
    _privacyRecognizer.dispose();
    super.dispose();
  }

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
                const SizedBox(height: AppSizes.xxl),
                const OrderYourCardInfo(),
                const SizedBox(height: AppSizes.md),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text.rich(
                      TextSpan(
                        style: Theme.of(context).textTheme.bodyMedium,
                        children: [
                          const TextSpan(
                            text: 'By ordering your card, you accept our ',
                          ),
                          TextSpan(
                            text: 'Terms of Use ',
                            recognizer: _termsRecognizer,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AppColors.black,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.black,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          const TextSpan(text: ' and '),
                          TextSpan(
                            text: 'Privacy Policy.',
                            recognizer: _privacyRecognizer,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AppColors.black,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.black,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          const TextSpan(
                            text: ' The card is issued by Zyro.',
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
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
              PrimaryButton(
                label: "Order your digital card",
                onPressed: () {
                  context.push(AppRoutes.customizeYourCard);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openTermsOfUse() {
    context.push(AppRoutes.terms);
  }

  void _openPrivacyPolicy() {
    context.push(AppRoutes.privacy);
  }
}
