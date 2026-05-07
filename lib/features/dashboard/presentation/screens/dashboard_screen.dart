import 'package:flutter/material.dart';
import 'package:zyro/core/constants/app_colors.dart';
import 'package:zyro/core/constants/app_spacing.dart';
import 'package:zyro/core/widgets/app_card.dart';
import 'package:zyro/features/dashboard/presentation/widgets/balance_card.dart';
import 'package:zyro/features/dashboard/presentation/widgets/quick_action_button.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            const _DashboardHeader(),
            const SizedBox(height: 22),
            const BalanceCard(),
            const SizedBox(height: 22),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.78,
              children: [
                QuickActionButton(
                  icon: Icons.swap_horiz_rounded,
                  label: 'Transfer',
                  onTap: () {},
                ),
                QuickActionButton(
                  icon: Icons.receipt_long_rounded,
                  label: 'Pay bills',
                  onTap: () {},
                ),
                QuickActionButton(
                  icon: Icons.phone_android_rounded,
                  label: 'Airtime',
                  onTap: () {},
                ),
                QuickActionButton(
                  icon: Icons.qr_code_scanner_rounded,
                  label: 'Scan',
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 24),
            const _SectionTitle(title: 'Recent activity'),
            const SizedBox(height: 12),
            const AppCard(
              child: Column(
                children: [
                  _TransactionTile(
                    icon: Icons.shopping_bag_rounded,
                    title: 'Mlimani City',
                    subtitle: 'Card payment',
                    amount: '-TZS 82,000',
                  ),
                  Divider(height: 24),
                  _TransactionTile(
                    icon: Icons.call_received_rounded,
                    title: 'Salary deposit',
                    subtitle: 'Zyro Savings',
                    amount: '+TZS 3,200,000',
                    isCredit: true,
                  ),
                  Divider(height: 24),
                  _TransactionTile(
                    icon: Icons.flash_on_rounded,
                    title: 'Luku token',
                    subtitle: 'Utilities',
                    amount: '-TZS 50,000',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.credit_card_rounded), label: 'Cards'),
          NavigationDestination(
              icon: Icon(Icons.bar_chart_rounded), label: 'Insights'),
          NavigationDestination(
              icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 24,
          backgroundColor: AppColors.primary,
          child: Text('MN',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Good morning',
                  style: TextStyle(color: AppColors.textSecondary)),
              Text('Meshack', style: Theme.of(context).textTheme.titleLarge),
            ],
          ),
        ),
        IconButton.filled(
          onPressed: () {},
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: AppColors.primary,
          ),
          icon: const Icon(Icons.notifications_none_rounded),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(title, style: Theme.of(context).textTheme.titleLarge);
  }
}

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.amount,
    this.isCredit = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String amount;
  final bool isCredit;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: AppColors.secondary.withAlpha(26),
          child: Icon(icon, color: AppColors.secondary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
              Text(subtitle,
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            ],
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            color: isCredit ? AppColors.success : AppColors.textPrimary,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}
