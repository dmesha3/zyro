import 'package:flutter/material.dart';

class DashboardSummary {
  const DashboardSummary({
    required this.userName,
    required this.totalBalance,
    required this.monthlyIncome,
    required this.monthlyExpense,
    required this.wallets,
    required this.cards,
    required this.transactions,
    required this.contacts,
    required this.categories,
    required this.cashflow,
  });

  final String userName;
  final double totalBalance;
  final double monthlyIncome;
  final double monthlyExpense;
  final List<WalletAccount> wallets;
  final List<PaymentCard> cards;
  final List<TransactionItem> transactions;
  final List<QuickContact> contacts;
  final List<SpendingCategory> categories;
  final List<CashflowPoint> cashflow;
}

class WalletAccount {
  const WalletAccount({
    required this.id,
    required this.name,
    required this.balance,
    required this.currency,
  });

  final String id;
  final String name;
  final double balance;
  final String currency;
}

class PaymentCard {
  const PaymentCard({
    required this.id,
    required this.holderName,
    required this.maskedNumber,
    required this.balance,
    required this.brand,
    required this.color,
  });

  final String id;
  final String holderName;
  final String maskedNumber;
  final double balance;
  final String brand;
  final Color color;
}

class TransactionItem {
  const TransactionItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.date,
    required this.icon,
    this.isCredit = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final double amount;
  final DateTime date;
  final IconData icon;
  final bool isCredit;
}

class QuickContact {
  const QuickContact({
    required this.name,
    required this.initials,
    required this.color,
  });

  final String name;
  final String initials;
  final Color color;
}

class SpendingCategory {
  const SpendingCategory({
    required this.name,
    required this.amount,
    required this.percent,
    required this.color,
  });

  final String name;
  final double amount;
  final double percent;
  final Color color;
}

class CashflowPoint {
  const CashflowPoint({
    required this.day,
    required this.inflow,
    required this.outflow,
  });

  final int day;
  final double inflow;
  final double outflow;
}
