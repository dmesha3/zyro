import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

class CashInterestTotalBalance extends StatelessWidget {
  const CashInterestTotalBalance({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _BalanceRow(
          icon: HugeIcons.strokeRoundedCoinsSwap,
          circleColor: AppColors.secondary,
          circleBorderColor: AppColors.secondary.withOpacity(0.8),
          iconColor: AppColors.white,
          label: "Interest",
          amount: "99.14 SGD",
          onTap: () {
            context.push(AppRoutes.interestBalacne);
          },
        ),
        const SizedBox(height: AppSizes.xl),
        _BalanceRow(
          icon: HugeIcons.strokeRoundedMoney03,
          circleColor: AppColors.background,
          circleBorderColor: AppColors.bgGray300,
          iconColor: AppColors.bgGray500,
          label: "Cash",
          amount: "30.00 SGD",
          onTap: () {
            context.push(AppRoutes.cashBalance);
          },
        ),
      ],
    );
  }
}

class _BalanceRow extends StatelessWidget {
  const _BalanceRow({
    required this.icon,
    required this.circleColor,
    required this.circleBorderColor,
    required this.iconColor,
    required this.label,
    required this.amount,
    required this.onTap,
  });

  final List<List<dynamic>> icon;
  final Color circleColor;
  final Color circleBorderColor;
  final Color iconColor;
  final String label;
  final String amount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: circleColor,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: circleBorderColor,
                    width: 1,
                  ),
                ),
                child: HugeIcon(
                  icon: icon,
                  color: iconColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: AppSizes.md),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: Theme.of(context).textTheme.bodyLarge),
                  Text(
                    amount,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ],
          ),
          const HugeIcon(
            icon: HugeIcons.strokeRoundedArrowRight01,
            color: AppColors.bgGray500,
            size: 20,
          ),
        ],
      ),
    );
  }
}
