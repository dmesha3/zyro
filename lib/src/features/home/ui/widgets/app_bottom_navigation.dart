import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({required this.currentIndex, super.key});

  final int currentIndex;

  static const _routes = [
    AppRoutes.dashboard,
    AppRoutes.wallet,
    AppRoutes.statistics,
    AppRoutes.transactions,
    AppRoutes.profile,
  ];

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      indicatorColor: AppColors.secondary,
      backgroundColor: AppColors.surface,
      onDestinationSelected: (index) => context.go(_routes[index]),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
        NavigationDestination(
            icon: Icon(Icons.credit_card_rounded), label: 'Cards'),
        NavigationDestination(
            icon: Icon(Icons.pie_chart_rounded), label: 'Stats'),
        NavigationDestination(
            icon: Icon(Icons.receipt_long_rounded), label: 'History'),
        NavigationDestination(
            icon: Icon(Icons.person_rounded), label: 'Profile'),
      ],
    );
  }
}
