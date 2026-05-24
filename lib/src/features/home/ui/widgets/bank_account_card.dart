import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/features/home/data/models/bank_account_card_model.dart';

class BankAccountCard extends StatelessWidget {
  const BankAccountCard({super.key});

  static const List<BankAccountCardModel> bankAccounts = [
    BankAccountCardModel(
      currency: "SGD",
      bankAccount: "99830",
      amount: "24.5",
      image: "assets/images/flags/singapore.png",
    ),
    BankAccountCardModel(
      currency: "USD",
      bankAccount: "19283",
      amount: "120.8",
      image: "assets/images/flags/usa.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final double cardWidth = MediaQuery.of(context).size.width * 0.6;
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: bankAccounts.length,
        itemBuilder: (context, item) {
          final account = bankAccounts[item];
          return Container(
            width: cardWidth,
            margin: const EdgeInsets.only(right: AppSizes.md),
            padding: const EdgeInsets.all(AppSizes.md),
            decoration: BoxDecoration(
              color: AppColors.gray,
              borderRadius: BorderRadius.circular(AppSizes.radiusMd),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.transparent,
                      backgroundImage: AssetImage(
                        account.image,
                      ),
                    ),
                    const SizedBox(
                      width: AppSizes.sm,
                    ),
                    Text(
                      account.currency,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const HugeIcon(
                          icon: HugeIcons.strokeRoundedBank,
                          size: 16,
                        ),
                        const SizedBox(
                          width: AppSizes.sm,
                        ),
                        Text(
                          "••  ${account.bankAccount}",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: AppSizes.xs,
                    ),
                    Text(
                      account.amount,
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
