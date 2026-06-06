import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_refresh_indicator.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/features/home/ui/controllers/dashboard_controller.dart';
import 'package:zyro/src/features/home/ui/widgets/details_updates.dart';

class CashPaymentDetails extends ConsumerStatefulWidget {
  const CashPaymentDetails({super.key});

  @override
  ConsumerState<CashPaymentDetails> createState() => _CashPaymentDetailsState();
}

class _CashPaymentDetailsState extends ConsumerState<CashPaymentDetails> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final summary = ref.watch(dashboardControllerProvider);
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(
        title: '',
        leadingType: CustomAppBarLeading.back,
        actions: [
          GestureDetector(
            onTap: () {},
            child: const HugeIcon(
              icon: HugeIcons.strokeRoundedHelpCircle,
              color: AppColors.black,
              size: 22,
            ),
          ),
          const SizedBox(width: AppSizes.sm),
          GestureDetector(
            onTap: () {},
            child: const HugeIcon(
              icon: HugeIcons.strokeRoundedMoreHorizontal,
              color: AppColors.black,
              size: 22,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: summary.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Center(child: Text(error.toString())),
          data: (data) => Column(
            children: [
              Expanded(
                child: AppRefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(dashboardControllerProvider);
                  },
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
                          DetailsUpdates(
                            transactions: data.transactions,
                            onTabChanged: (v) =>
                                setState(() => _selectedTab = v),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSizes.screenPadding,
                  0,
                  AppSizes.screenPadding,
                  AppSizes.lg,
                ),
                child: _selectedTab == 0
                    ? PrimaryButton(
                        label: "Cancel transfer",
                        backgroundColor: AppColors.error.withOpacity(0.2),
                        textColor: AppColors.error,
                        onPressed: () {
                          context.push(AppRoutes.customizeYourCard);
                        },
                      )
                    : PrimaryButton(
                        label: "Get receipt",
                        onPressed: () {},
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
