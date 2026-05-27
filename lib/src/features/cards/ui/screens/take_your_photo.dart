import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

class TakeYourPhoto extends StatelessWidget {
  const TakeYourPhoto({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: '',
        leadingType: CustomAppBarLeading.back,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Verify your identity with your identity card',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: AppSizes.xxl),
              const Center(
                child: CircleAvatar(
                  radius: AppSizes.radius7xl,
                  backgroundColor: AppColors.gray,
                  child: HugeIcon(
                    icon: HugeIcons.strokeRoundedIdentityCard,
                    color: AppColors.black,
                    size: AppSizes.radius4xl,
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.xxl),
              Text(
                "Go and get your identity card -- you'll need to take a photo of it.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(),
              ),
              const SizedBox(height: AppSizes.xs),
              const SizedBox(height: AppSizes.xxl),
              Row(
                children: [
                  const HugeIcon(
                    icon: HugeIcons.strokeRoundedLockPassword,
                    color: AppColors.black,
                    size: 20,
                  ),
                  const SizedBox(
                    width: AppSizes.md,
                  ),
                  Text(
                    "Your data is processed securely",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.xs),
              const Spacer(),

              // TODO: real camera screens
              PrimaryButton(
                label: "Take photo",
                onPressed: () {
                  context.push(AppRoutes.confirmYourDoc);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
