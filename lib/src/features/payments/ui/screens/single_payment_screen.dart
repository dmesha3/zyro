import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_card.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/features/payments/ui/widgets/payment_category_card.dart';

class SinglePaymentScreen extends StatelessWidget {
  const SinglePaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Single payment')),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.screenPadding),
        children: const [
          PaymentCategoryCard(
            icon: Icons.play_circle_fill_rounded,
            title: 'Netflix Premium 4K',
            subtitle: 'Subscription payment',
          ),
          SizedBox(height: AppSizes.lg),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Source', style: TextStyle(fontWeight: FontWeight.w800)),
                SizedBox(height: AppSizes.md),
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.secondary,
                      child: Icon(Icons.credit_card_rounded,
                          color: AppColors.white),
                    ),
                    SizedBox(width: AppSizes.md),
                    Expanded(child: Text('Debit card · Single payment')),
                    Text('Change',
                        style: TextStyle(fontWeight: FontWeight.w800)),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: AppSizes.lg),
          AppCard(
            child: Column(
              children: [
                _PaymentRow(label: 'Monthly price', value: 'TZS 22,990'),
                Divider(height: 28),
                _PaymentRow(label: 'Reference', value: 'Shopia1123'),
                Divider(height: 28),
                _PaymentRow(label: 'Platform participation', value: '0.2%'),
              ],
            ),
          ),
          SizedBox(height: AppSizes.xxl),
          PrimaryButton(label: 'Authorize', onPressed: null),
        ],
      ),
    );
  }
}

class _PaymentRow extends StatelessWidget {
  const _PaymentRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(label)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
      ],
    );
  }
}
