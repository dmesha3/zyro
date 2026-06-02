import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/features/home/ui/widgets/cash_interest_total_balance.dart';
import 'package:zyro/src/features/home/ui/widgets/spending.dart';
import 'package:zyro/src/features/home/ui/widgets/total_returns.dart';

class TotalBalanceScreen extends StatelessWidget {
  const TotalBalanceScreen({super.key});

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
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Total balance",
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(
                            width: AppSizes.xs,
                          ),
                          const HugeIcon(
                            icon: HugeIcons.strokeRoundedHelpCircle,
                            color: AppColors.textSecondary,
                            size: 18,
                          )
                        ],
                      ),
                      const SizedBox(
                        height: AppSizes.xs,
                      ),
                      Text(
                        "129.14 SGD",
                        style:
                            Theme.of(context).textTheme.headlineLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: AppSizes.xxl,
                ),
                const CashInterestTotalBalance(),
                const SizedBox(
                  height: AppSizes.xxl,
                ),
                const TotalReturns(),
                const SizedBox(
                  height: AppSizes.xxl,
                ),
                const Spending(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
