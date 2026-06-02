import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/features/home/domain/entities/finance_entities.dart';
import 'package:zyro/src/features/home/domain/repositories/dashboard_repository.dart';
import 'package:zyro/src/features/home/domain/usecases/get_dashboard_summary.dart';

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return const MockDashboardRepository();
});

final getDashboardSummaryProvider = Provider<GetDashboardSummary>((ref) {
  return GetDashboardSummary(ref.watch(dashboardRepositoryProvider));
});

class MockDashboardRepository implements DashboardRepository {
  const MockDashboardRepository();

  @override
  Future<DashboardSummary> getDashboard() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final now = DateTime.now();

    return DashboardSummary(
      userName: 'Meshack',
      totalBalance: 120432050,
      monthlyIncome: 41321000,
      monthlyExpense: 43111000,
      wallets: const [
        WalletAccount(
          id: 'main',
          name: 'Main wallet',
          balance: 84342000,
          currency: 'TZS',
        ),
        WalletAccount(
          id: 'savings',
          name: 'Savings pocket',
          balance: 27450000,
          currency: 'TZS',
        ),
      ],
      cards: const [
        PaymentCard(
          id: 'visa-primary',
          holderName: 'Meshack N.',
          maskedNumber: '3342 .... 1283',
          balance: 20432050,
          brand: 'VISA',
          color: AppColors.secondary,
        ),
        PaymentCard(
          id: 'virtual-secondary',
          holderName: 'Zyro Virtual',
          maskedNumber: '4891 .... 7742',
          balance: 7420000,
          brand: 'VIRTUAL',
          color: AppColors.primary,
        ),
      ],
      transactions: [
        TransactionItem(
          id: 'groceries',
          title: 'Groceries',
          subtitle: 'Food market',
          amount: -203000,
          date: now.subtract(const Duration(hours: 2)),
          icon: Icons.shopping_bag_rounded,
        ),
        TransactionItem(
          id: 'salary',
          title: 'Receive transfer',
          subtitle: 'Money in',
          amount: 334000,
          date: now.subtract(const Duration(hours: 4)),
          icon: Icons.call_received_rounded,
          isCredit: true,
        ),
        TransactionItem(
          id: 'electricity',
          title: 'Electricity',
          subtitle: 'Bill payment',
          amount: -50000,
          date: now.subtract(const Duration(days: 1)),
          icon: Icons.bolt_rounded,
        ),
        TransactionItem(
          id: 'netflix',
          title: 'Netflix Premium',
          subtitle: 'Subscription',
          amount: -22990,
          date: now.subtract(const Duration(days: 2)),
          icon: Icons.play_circle_fill_rounded,
        ),
        TransactionItem(
          id: 'electricity',
          title: 'Electricity',
          subtitle: 'Bill payment',
          amount: -50000,
          date: now.subtract(const Duration(days: 1)),
          icon: Icons.bolt_rounded,
        ),
        TransactionItem(
          id: 'salary',
          title: 'Receive transfer',
          subtitle: 'Money in',
          amount: 334000,
          date: now.subtract(const Duration(hours: 4)),
          icon: Icons.call_received_rounded,
          isCredit: true,
        ),
        TransactionItem(
          id: 'netflix',
          title: 'Netflix Premium',
          subtitle: 'Subscription',
          amount: -22990,
          date: now.subtract(const Duration(days: 2)),
          icon: Icons.play_circle_fill_rounded,
        ),
      ],
      contacts: const [
        QuickContact(
            name: 'Jennifer', initials: 'JM', color: Color(0xFFF2B8A2)),
        QuickContact(name: 'Sam', initials: 'SA', color: AppColors.primary),
        QuickContact(name: 'Joe', initials: 'JO', color: Color(0xFFD97757)),
        QuickContact(name: 'Mia', initials: 'MI', color: Color(0xFFC7A7D9)),
        QuickContact(name: 'Kevin', initials: 'KV', color: Color(0xFFE4D27C)),
      ],
      categories: const [
        SpendingCategory(
          name: 'Daily essentials',
          amount: 28022000,
          percent: 65,
          color: AppColors.secondary,
        ),
        SpendingCategory(
          name: 'Electricity',
          amount: 8622000,
          percent: 20,
          color: AppColors.warning,
        ),
        SpendingCategory(
          name: 'Others',
          amount: 6467000,
          percent: 15,
          color: AppColors.primary,
        ),
      ],
      cashflow: const [
        CashflowPoint(day: 1, inflow: 3.1, outflow: 2.4),
        CashflowPoint(day: 5, inflow: 4.8, outflow: 3.9),
        CashflowPoint(day: 10, inflow: 3.6, outflow: 4.4),
        CashflowPoint(day: 15, inflow: 6.2, outflow: 3.2),
        CashflowPoint(day: 20, inflow: 5.1, outflow: 4.6),
        CashflowPoint(day: 25, inflow: 7.0, outflow: 5.3),
        CashflowPoint(day: 30, inflow: 6.4, outflow: 4.1),
      ],
    );
  }
}
