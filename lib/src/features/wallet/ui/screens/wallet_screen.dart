import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/loading_view.dart';
import 'package:zyro/src/features/dashboard/ui/controllers/dashboard_controller.dart';
import 'package:zyro/src/features/dashboard/ui/widgets/app_bottom_navigation.dart';
import 'package:zyro/src/features/dashboard/ui/widgets/quick_action_button.dart';
import 'package:zyro/src/features/dashboard/ui/widgets/section_header.dart';
import 'package:zyro/src/features/dashboard/ui/widgets/transaction_tile.dart';
import 'package:zyro/src/features/wallet/ui/widgets/wallet_card.dart';

class WalletScreen extends ConsumerWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(dashboardControllerProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Card collection')),
      body: summary.when(
        loading: () => const LoadingView(),
        error: (error, _) => Center(child: Text(error.toString())),
        data: (data) => ListView(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          children: [
            SizedBox(
              height: 210,
              child: PageView(
                controller: PageController(viewportFraction: 0.92),
                children: [
                  for (final card in data.cards)
                    Padding(
                      padding: const EdgeInsets.only(right: AppSizes.md),
                      child: WalletCard(card: card),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                QuickActionButton(
                    icon: Icons.swap_horiz_rounded,
                    label: 'Transfer',
                    onTap: () {}),
                QuickActionButton(
                    icon: Icons.add_rounded, label: 'Topup', onTap: () {}),
                QuickActionButton(
                    icon: Icons.lock_rounded, label: 'Freeze', onTap: () {}),
                QuickActionButton(
                    icon: Icons.settings_rounded,
                    label: 'Setting',
                    onTap: () {}),
              ],
            ),
            const SizedBox(height: AppSizes.xl),
            const SectionHeader(title: 'Today transactions'),
            for (final transaction in data.transactions)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSizes.lg),
                child: TransactionTile(transaction: transaction),
              ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(currentIndex: 1),
    );
  }
}
