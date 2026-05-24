import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_card.dart';
import 'package:zyro/src/core/widgets/loading_view.dart';
import 'package:zyro/src/features/home/ui/controllers/dashboard_controller.dart';
import 'package:zyro/src/features/home/ui/widgets/app_bottom_navigation.dart';
import 'package:zyro/src/features/home/ui/widgets/bank_account_card.dart';
import 'package:zyro/src/features/home/ui/widgets/section_header.dart';
import 'package:zyro/src/features/home/ui/widgets/transaction_tile.dart';
import 'package:zyro/src/features/statistics/ui/widgets/statistics_card.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(dashboardControllerProvider);
    return Scaffold(
      body: SafeArea(
        child: summary.when(
          loading: () => const LoadingView(),
          error: (error, stackTrace) => Center(child: Text(error.toString())),
          data: (data) => ListView(
            padding: const EdgeInsets.all(AppSizes.screenPadding),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    maxRadius: 24,
                    backgroundColor: AppColors.gray,
                    child: Text(
                      'MN',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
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
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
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
                          onPressed: () {},
                          icon: const HugeIcon(
                            icon: HugeIcons.strokeRoundedViewOff,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.xl),
              Row(
                children: [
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
                      decoration: const BoxDecoration(
                        color: AppColors.gray,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () {},
                        padding: EdgeInsets.zero,
                        icon: const HugeIcon(
                          icon: HugeIcons.strokeRoundedAnalytics03,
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
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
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
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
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
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.black,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.md),
              BankAccountCard(),
              const SizedBox(height: AppSizes.md),
              SectionHeader(
                title: 'Recent transactions',
                actionLabel: 'See all',
                onAction: () => context.go(AppRoutes.transactions),
              ),
              AppCard(
                child: Column(
                  children: [
                    for (final transaction in data.transactions.take(3)) ...[
                      TransactionTile(transaction: transaction),
                      if (transaction != data.transactions.take(3).last)
                        const Divider(height: 24),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSizes.xl),
              const SectionHeader(title: 'Quick transfer'),
              SizedBox(
                height: 82,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: data.contacts.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(width: AppSizes.md),
                  itemBuilder: (context, index) {
                    final contact = data.contacts[index];
                    return Column(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: contact.color,
                          child: Text(contact.initials),
                        ),
                        const SizedBox(height: AppSizes.xs),
                        Text(contact.name,
                            style: const TextStyle(fontSize: 12)),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSizes.xl),
              StatisticsCard(categories: data.categories),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(currentIndex: 0),
    );
  }
}
