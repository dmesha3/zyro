import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/hugeicon_close_button.dart';
import 'package:zyro/src/features/cards/ui/widgets/payment_method_info.dart';

class AddPaymentMethod extends StatelessWidget {
  const AddPaymentMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.92,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (_, scrollController) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.screenPadding,
              vertical: AppSizes.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HugeIconCloseButton(
                  icon: HugeIcons.strokeRoundedCancel01,
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  color: AppColors.textPrimary,
                  size: 22,
                  strokeWidth: 2,
                  onPressed: () => Navigator.maybePop(context),
                ),
                const SizedBox(
                  height: AppSizes.lg,
                ),
                Text(
                  "How do you want to pay?",
                  textAlign: TextAlign.start,
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(fontWeight: FontWeight.w500),
                ),
                const SizedBox(
                  height: AppSizes.xxl,
                ),
                Text("Other payment methods",
                    textAlign: TextAlign.start,
                    style: Theme.of(context).textTheme.bodyMedium),
                const Divider(
                  color: AppColors.bgGray300,
                  thickness: 0.5,
                ),
                PaymentMethodInfo(
                  onTap: (_) => Navigator.maybePop(context),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
