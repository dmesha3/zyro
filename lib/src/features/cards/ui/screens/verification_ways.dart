import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';

class VerificationWays extends StatelessWidget {
  const VerificationWays({super.key});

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
                'How would you like to verify?',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              
              const SizedBox(height: AppSizes.md),
              const Text("Recommendation Option"),
              const SizedBox(height: AppSizes.xs),
              _InfoRow(
                icon: HugeIcons.strokeRoundedLogin01,
                title: "Verify instantly using Singpass",
                description: "Log into MyInfo with Singpass",
                onTap: () => context.push(AppRoutes.verifyYourIdentity),
              ),
              const SizedBox(height: AppSizes.xxl),
              const Text("Other ways of verifying"),
              const SizedBox(height: AppSizes.xs),
              _InfoRow(
                icon: HugeIcons.strokeRoundedDoc01,
                title: "Verify using other documents",
                description: "Upload your ID which includes your nationality.",
                onTap: () => context.push(AppRoutes.verifyYourIdentity),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final List<List<dynamic>> icon;
  final String title;
  final String description;
  final VoidCallback? onTap;

  const _InfoRow({
    required this.icon,
    required this.title,
    required this.description,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSizes.sm),
      child: InkWell(
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: CircleAvatar(
                backgroundColor: AppColors.gray,
                child: HugeIcon(
                  icon: icon,
                  color: AppColors.black,
                  size: 18,
                ),
              ),
            ),
            const SizedBox(width: AppSizes.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: AppSizes.xs),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            if (onTap != null) ...[
              const SizedBox(width: AppSizes.md),
              const Padding(
                padding: EdgeInsets.only(top: 6.0),
                child: HugeIcon(
                  icon: HugeIcons.strokeRoundedArrowRight01,
                  color: AppColors.black,
                  size: 20,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
