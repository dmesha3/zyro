import 'package:flutter/material.dart';
import 'package:zyro/src/features/cards/ui/screens/card_screen.dart';
import 'package:zyro/src/features/home/ui/screens/dashboard_screen.dart';
import 'package:zyro/src/features/main/ui/widgets/app_bottom_navigation.dart';
import 'package:zyro/src/features/payments/ui/screens/single_payment_screen.dart';
import 'package:zyro/src/features/transfers/ui/screens/transfer_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final _screens = const [
    DashboardScreen(),
    CardScreen(),
    TransferScreen(),
    SinglePaymentScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
