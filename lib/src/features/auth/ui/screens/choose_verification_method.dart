import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';

class ChooseVerificationMethod extends StatefulWidget {
  const ChooseVerificationMethod({super.key});

  @override
  State<ChooseVerificationMethod> createState() =>
      _ChooseVerificationMethodState();
}

class _ChooseVerificationMethodState extends State<ChooseVerificationMethod> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        leadingType: CustomAppBarLeading.close,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Choose a 2-step verification method',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: AppSizes.sm),
              Text(
                "For text, voice call and WhatsApp, we'll use your primary phone number *******7931",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSizes.xl),
              Column(
                children: [
                  _OptionTile(
                    icon: HugeIcons.strokeRoundedMessage01,
                    title: "Receive code by text",
                    onTap: () {
                      context.push(AppRoutes.otp);
                    },
                  ),
                  const SizedBox(height: AppSizes.xl),
                  _OptionTile(
                    icon: HugeIcons.strokeRoundedCustomerService01,
                    title: "Receive code by voice call",
                    onTap: () {},
                  ),
                  const SizedBox(height: AppSizes.xl),
                  _OptionTile(
                    icon: HugeIcons.strokeRoundedWhatsapp,
                    title: "Receive code by WhatsApp",
                    onTap: () {},
                  ),
                  const SizedBox(height: AppSizes.xl),
                  _OptionTile(
                    icon: HugeIcons.strokeRoundedSmartPhone02,
                    title: "Resend app notification",
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final List<List<dynamic>> icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.textPrimary.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Center(
              child: HugeIcon(
                icon: icon,
                color: AppColors.textPrimary,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500, color: AppColors.textPrimary),
            ),
          ),
          const SizedBox(width: AppSizes.sm),
          const HugeIcon(
            icon: HugeIcons.strokeRoundedArrowRight01,
            color: AppColors.textPrimary,
            size: 20,
          ),
        ],
      ),
    );
  }
}
