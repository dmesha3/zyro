import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/loading_view.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/features/home/ui/controllers/dashboard_controller.dart';

class CardScreen extends ConsumerWidget {
  const CardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(dashboardControllerProvider);
    return Scaffold(
      appBar: const CustomAppBar(
        title: '',
      ),
      body: summary.when(
        loading: () => const LoadingView(),
        error: (error, _) => Center(child: Text(error.toString())),
        data: (data) => Padding(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/images/visa_world_card.png",
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: AppSizes.xl),
                    Text(
                      "Global spending made simple".toUpperCase(),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    const SizedBox(height: AppSizes.md),
                    Text(
                      "Spend abroad and at home. No markups, no transaction fee.",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.bgGray500,
                          ),
                    ),
                  ],
                ),
              ),
              PrimaryButton(
                label: "Order a debit card",
                onPressed: () {
                  context.push(AppRoutes.chooseYourCard);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
