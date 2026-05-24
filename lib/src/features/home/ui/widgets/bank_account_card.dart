import 'package:dotted_border/dotted_border.dart';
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
        itemCount: bankAccounts.length + 1,
        itemBuilder: (context, index) {
          if (index == bankAccounts.length) {
            return _buildAddAccountCard(context, cardWidth);
          }

          return _buildAccountCard(context, bankAccounts[index], cardWidth);
        },
      ),
    );
  }
}

Widget _buildAccountCard(
    BuildContext context, BankAccountCardModel account, double width) {
  return Container(
    width: width,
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
              backgroundImage: AssetImage(account.image),
            ),
            const SizedBox(width: AppSizes.sm),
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
                const HugeIcon(icon: HugeIcons.strokeRoundedBank, size: 16),
                const SizedBox(width: AppSizes.sm),
                Text("· · ${account.bankAccount}",
                    style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
            const SizedBox(height: AppSizes.xs),
            Text(
              account.amount,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget _buildAddAccountCard(BuildContext context, double width) {
  return GestureDetector(
    onTap: () {},
    child: Padding(
      padding: const EdgeInsets.only(right: AppSizes.md),
      child: DottedBorder(
        color: AppColors.black.withOpacity(0.2),
        strokeWidth: 1.5,
        dashPattern: const [5, 4],
        borderType: BorderType.RRect,
        radius: const Radius.circular(AppSizes.radiusMd),
        child: Container(
          width: width,
          padding: const EdgeInsets.all(AppSizes.md),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.black.withOpacity(0.1),
                        width: 1,
                      ),
                    ),
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundColor: AppColors.background,
                      child: HugeIcon(
                        icon: HugeIcons.strokeRoundedPlusSign,
                        color: AppColors.black,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSizes.sm),
                  Text(
                    "New",
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                "Spend, save and share money in 40+ currencies",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.black.withOpacity(0.6),
                      // height: 1.2,
                    ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
