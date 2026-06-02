import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/loading_view.dart';
import 'package:zyro/src/features/home/ui/controllers/dashboard_controller.dart';

import 'package:zyro/src/features/home/ui/widgets/bank_account_card.dart';
import 'package:zyro/src/features/home/ui/widgets/section_header.dart';
import 'package:zyro/src/features/home/ui/widgets/transaction_tile.dart';
import 'package:zyro/src/features/home/ui/widgets/transfer_calculator.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  bool showBalance = false;

  @override
  Widget build(BuildContext context) {
    final summary = ref.watch(dashboardControllerProvider);
    return Scaffold(
      body: SafeArea(
        child: summary.when(
          loading: () => const LoadingView(),
          error: (error, stackTrace) => Center(child: Text(error.toString())),
          data: (data) => Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSizes.screenPadding,
                  AppSizes.lg,
                  AppSizes.screenPadding,
                  AppSizes.sm,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleAvatar(
                      maxRadius: 24,
                      backgroundColor: AppColors.gray,
                      child: Text(
                        'MN',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.black,
                            elevation: 0,
                            shape: const StadiumBorder(),
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSizes.md,
                              vertical: 0,
                            ),
                          ),
                          child: Text(
                            "Earn SGD 100",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                        const SizedBox(width: AppSizes.sm),
                        Container(
                          width: 36,
                          height: 36,
                          decoration: const BoxDecoration(
                            color: AppColors.gray,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            onPressed: () {
                              setState(() => showBalance = !showBalance);
                            },
                            icon: HugeIcon(
                              icon: showBalance
                                  ? HugeIcons.strokeRoundedEye
                                  : HugeIcons.strokeRoundedViewOff,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: CustomRefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(dashboardControllerProvider);
                  },
                  builder: (context, child, controller) {
                    return Stack(
                      children: [
                        if (!controller.isIdle)
                          Positioned(
                            top: 35.0 * controller.value,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Opacity(
                                opacity: controller.value.clamp(0.0, 1.0),
                                child: Transform.rotate(
                                  angle: controller.value *
                                      6.28, // Rotates 360 deg
                                  child: const HugeIcon(
                                    icon: HugeIcons.strokeRoundedLoading03,
                                    color: AppColors.textPrimary,
                                    size: 30,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        Transform.translate(
                          offset: Offset(0, 80.0 * controller.value),
                          child: child,
                        ),
                      ],
                    );
                  },
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(
                      AppSizes.screenPadding,
                      0,
                      AppSizes.screenPadding,
                      AppSizes.screenPadding,
                    ),
                    children: [
                      const SizedBox(height: AppSizes.md),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          if (showBalance)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Total balance"),
                                Text(
                                  "27.42 SGD",
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(fontWeight: FontWeight.w600),
                                ),
                              ],
                            )
                          else
                            Text(
                              "Welcome to Zyro",
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                          const SizedBox(width: AppSizes.md),
                          SizedBox(
                            width: 36,
                            height: 36,
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.bgGray300.withOpacity(0.6),
                                ),
                              ),
                              child: IconButton(
                                onPressed: () {
                                  context.push(AppRoutes.totalBalance);
                                },
                                padding: EdgeInsets.zero,
                                icon: const HugeIcon(
                                  icon: HugeIcons.strokeRoundedAnalytics03,
                                  color: AppColors.textPrimary,
                                  size: 18,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSizes.md),
                      Row(
                        children: [
                          ElevatedButton(
                            onPressed: () => context.go(AppRoutes.transfer),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: AppColors.black,
                              elevation: 0,
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSizes.md,
                                vertical: 0,
                              ),
                            ),
                            child: Text(
                              'Send',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                          const SizedBox(width: AppSizes.md),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.gray,
                              foregroundColor: AppColors.black,
                              elevation: 0,
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSizes.md,
                                vertical: 0,
                              ),
                            ),
                            child: Text(
                              'Add Money',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                          const SizedBox(width: AppSizes.md),
                          ElevatedButton(
                            onPressed: () => context.go(AppRoutes.payment),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.gray,
                              foregroundColor: AppColors.black,
                              elevation: 0,
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSizes.md,
                                vertical: 0,
                              ),
                            ),
                            child: Text(
                              'Request',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSizes.md),
                      const BankAccountCard(),
                      const SizedBox(height: AppSizes.md),
                      SectionHeader(
                        title: 'Transactions',
                        actionLabel: 'See all',
                        onAction: () => context.go(AppRoutes.transactions),
                      ),
                      Column(
                        children: [
                          for (final transaction
                              in data.transactions.take(3)) ...[
                            TransactionTile(transaction: transaction),
                            if (transaction != data.transactions.take(3).last)
                              const SizedBox(height: AppSizes.md),
                          ],
                        ],
                      ),
                      const SizedBox(height: AppSizes.xl),
                      const SectionHeader(title: 'Transfer calculator'),
                      const SizedBox(height: AppSizes.xs),
                      const TransferCalculator(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
