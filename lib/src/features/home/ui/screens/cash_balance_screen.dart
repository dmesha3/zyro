import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/features/home/ui/controllers/dashboard_controller.dart';
import 'package:zyro/src/features/home/ui/widgets/transactions_options.dart';

class CashBalanceScreen extends ConsumerWidget {
  const CashBalanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(dashboardControllerProvider);
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Cash',
        leadingType: CustomAppBarLeading.back,
      ),
      body: SafeArea(
        child: summary.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Center(child: Text(error.toString())),
          data: (data) => CustomRefreshIndicator(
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
                            angle: controller.value * 6.28,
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
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.screenPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Total cash",
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: AppSizes.xs),
                          Text(
                            "30.00 SGD",
                            style: Theme.of(context)
                                .textTheme
                                .headlineLarge
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSizes.xl),
                    Center(
                      child: IntrinsicWidth(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSizes.md,
                            vertical: AppSizes.xs,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.secondary.withOpacity(0.12),
                            borderRadius:
                                BorderRadius.circular(AppSizes.radius4xl),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const CircleAvatar(
                                radius: 16,
                                backgroundColor: AppColors.transparent,
                                child: HugeIcon(
                                  icon: HugeIcons.strokeRoundedBank,
                                  color: AppColors.secondary,
                                  size: 18,
                                ),
                              ),
                              const SizedBox(width: AppSizes.sm),
                              Text(
                                "999***120",
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSizes.xxl),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _ActionButton(
                          icon: HugeIcons.strokeRoundedPlusSign,
                          label: "Add",
                          onTap: () {},
                        ),
                        _ActionButton(
                          icon: HugeIcons.strokeRoundedArrowLeftRight,
                          label: "Covert",
                          onTap: () {},
                        ),
                        _ActionButton(
                          icon: HugeIcons.strokeRoundedArrowUp02,
                          label: "Send",
                          onTap: () {},
                        ),
                        _ActionButton(
                          icon: HugeIcons.strokeRoundedArrowDown02,
                          label: "Request",
                          onTap: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSizes.xxl),
                    TransactionsOptions(transactions: data.transactions),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final List<List<dynamic>> icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Ink(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: InkWell(
              onTap: onTap,
              customBorder: const CircleBorder(),
              child: Center(
                child: HugeIcon(
                  icon: icon,
                  color: AppColors.black,
                  size: 24,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSizes.xs),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
