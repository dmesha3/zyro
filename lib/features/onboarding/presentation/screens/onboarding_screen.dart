import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/app/router/app_routes.dart';
import 'package:zyro/core/constants/app_colors.dart';
import 'package:zyro/core/constants/app_spacing.dart';
import 'package:zyro/core/widgets/app_button.dart';
import 'package:zyro/core/widgets/app_card.dart';
import 'package:zyro/core/widgets/brand_mark.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  BrandMark(size: 48),
                  SizedBox(width: 12),
                  Text(
                    'Zyro',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
                  ),
                ],
              ),
              const Spacer(),
              const _PhonePreview(),
              const SizedBox(height: 28),
              Text(
                'Your money, clear and close.',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 12),
              const Text(
                'Send, save, pay, and track every shilling with secure '
                'mobile-first banking built for daily life.',
                style: TextStyle(
                    color: AppColors.textSecondary, fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 28),
              AppButton(
                label: 'Get started',
                icon: Icons.arrow_forward_rounded,
                onPressed: () => context.go(AppRoutes.login),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PhonePreview extends StatelessWidget {
  const _PhonePreview();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.primary,
                child: Icon(Icons.lock, color: Colors.white),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Secure account access',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            height: 118,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(22),
            ),
            padding: const EdgeInsets.all(18),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Available balance',
                    style: TextStyle(color: Colors.white70)),
                Spacer(),
                Text(
                  'TZS 12,480,500',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w900),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
