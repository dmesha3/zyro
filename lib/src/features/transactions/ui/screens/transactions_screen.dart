import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/loading_view.dart';
import 'package:zyro/src/features/dashboard/ui/controllers/dashboard_controller.dart';
import 'package:zyro/src/features/dashboard/ui/widgets/app_bottom_navigation.dart';
import 'package:zyro/src/features/dashboard/ui/widgets/transaction_tile.dart';

class TransactionsScreen extends ConsumerWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(dashboardControllerProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Transactions')),
      body: summary.when(
        loading: () => const LoadingView(),
        error: (error, _) => Center(child: Text(error.toString())),
        data: (data) => ListView.separated(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          itemCount: data.transactions.length,
          separatorBuilder: (_, __) => const Divider(height: 28),
          itemBuilder: (context, index) => TransactionTile(
            transaction: data.transactions[index],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(currentIndex: 3),
    );
  }
}
