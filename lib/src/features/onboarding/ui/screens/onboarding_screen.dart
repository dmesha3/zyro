import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/features/auth/ui/controllers/auth_flow_controller.dart';

// ignore_for_file: deprecated_member_use

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.pineTeal,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Zyro',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: AppSizes.xxl),
              const Text(
                'Money control for every move',
                style: TextStyle(
                  color: AppColors.textOnDark,
                  fontSize: 38,
                  height: 1.04,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: AppSizes.md),
              const Text(
                'Track spending, move funds, pay bills, and manage secure cards from one polished wallet.',
                style: TextStyle(
                    color: AppColors.mutedOnDark, fontSize: 16, height: 1.4),
              ),
              const Spacer(),
              Container(
                height: 310,
                width: double.infinity,
                padding: const EdgeInsets.all(AppSizes.xl),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.12),
                  ),
                ),
                child: Stack(
                  children: [
                    const Positioned(
                      left: 0,
                      top: 10,
                      child: Icon(Icons.account_balance_wallet_rounded,
                          size: 98, color: AppColors.drySage),
                    ),
                    Positioned(
                      right: 0,
                      top: 58,
                      child: _MiniCard(
                        color: AppColors.fern.withOpacity(0.9),
                      ),
                    ),
                    const Positioned(
                      left: 22,
                      bottom: 18,
                      right: 22,
                      child: _OnboardingPhone(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSizes.xl),
              PrimaryButton(
                label: 'Open free account',
                onPressed: () async {
                  await ref
                      .read(authFlowControllerProvider.notifier)
                      .completeOnboarding();
                  if (context.mounted) context.go('/phone');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniCard extends StatelessWidget {
  const _MiniCard({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 210,
      height: 132,
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Zyro Card', style: TextStyle(color: AppColors.white)),
          Spacer(),
          Text('TZS 20.4M',
              style: TextStyle(
                  color: AppColors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}

class _OnboardingPhone extends StatelessWidget {
  const _OnboardingPhone();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 148,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(28),
      ),
      child: const Center(
        child: Icon(Icons.auto_graph_rounded,
            color: AppColors.hunterGreen, size: 78),
      ),
    );
  }
}
