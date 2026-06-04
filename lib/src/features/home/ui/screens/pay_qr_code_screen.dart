import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

class PayQrCodeScreen extends StatelessWidget {
  const PayQrCodeScreen({super.key});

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
                Text(
                  "Pay with a QR Code",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: AppSizes.md),
                Text(
                  "Save and upload this QR code to your banking apps Scan & Pay to complete this transfer",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Image.asset(
                  "assets/images/pay_qr_code.png",
                  fit: BoxFit.contain,
                ),
                Center(
                  child: IntrinsicWidth(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.md,
                        vertical: AppSizes.xs,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(AppSizes.radius4xl),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CircleAvatar(
                            radius: 16,
                            backgroundColor: AppColors.transparent,
                            child: HugeIcon(
                              icon: HugeIcons.strokeRoundedDownload01,
                              color: AppColors.secondary,
                              size: 18,
                            ),
                          ),
                          Text(
                            "Save",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(color: AppColors.secondary),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSizes.xxl),
                const _Disclaimer(),
                const SizedBox(height: AppSizes.md),
                Text(
                  "Or manually enter these details into your bank app",
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(color: AppColors.textSecondary),
                ),
                const SizedBox(height: AppSizes.xl),
                const PaymentDetailRow(
                  detail: PaymentDetail(
                    "Virtual Payment Address (VPA)",
                    "UE12KJ9MP29IN#ZYRO",
                  ),
                ),
                const PaymentDetailRow(
                  detail: PaymentDetail(
                    "Entity name",
                    "ZYRO EAST-AFRICAN CO LTD",
                  ),
                ),
                const PaymentDetailRow(
                  detail: PaymentDetail(
                    "Amount",
                    "10,000 TZS",
                  ),
                ),
                const PaymentDetailRow(
                  detail: PaymentDetail(
                    "Reference",
                    "P9988032828",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.bgGray200, width: 0.8),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.screenPadding,
            AppSizes.md,
            AppSizes.screenPadding,
            AppSizes.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PrimaryButton(
                label: "I have already paid",
                onPressed: () {
                  context.push(AppRoutes.cashPaymentDetails);
                },
              ),
              const SizedBox(height: AppSizes.md),
              PrimaryButton(
                label: "I will pay later",
                backgroundColor: AppColors.primary.withOpacity(0.3),
                onPressed: () {
                  context.push(AppRoutes.cashPaymentDetails);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Disclaimer extends StatelessWidget {
  const _Disclaimer();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.lg,
        vertical: AppSizes.lg,
      ),
      decoration: BoxDecoration(
          color: AppColors.gray,
          borderRadius: BorderRadius.circular(AppSizes.lg)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: AppColors.warning.withOpacity(0.4),
            child: const HugeIcon(
              icon: HugeIcons.strokeRoundedExclamationMark,
              color: AppColors.black,
              size: 20,
            ),
          ),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Text(
              "For your payment to be accepted, you must pay from a bank account in the same name as your Zyro account: 9000999",
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}

class PaymentDetail {
  const PaymentDetail(this.label, this.value);
  final String label;
  final String value;
}

class PaymentDetailRow extends StatelessWidget {
  const PaymentDetailRow({required this.detail, super.key});

  final PaymentDetail detail;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            detail.label,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: AppSizes.xs),
          Text(
            detail.value,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}
