import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({required this.currentIndex, super.key});

  final int currentIndex;

  static const _routes = [
    AppRoutes.home,
    AppRoutes.cards,
    AppRoutes.transfer,
    AppRoutes.payment,
  ];

  @override
  Widget build(BuildContext context) {
    Color iconColor(int index) =>
        index == currentIndex ? AppColors.black : AppColors.bgGray400;

    return Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(
            color: AppColors.bgGray200,
            width: 0.8,
          ),
        ),
      ),
      child: NavigationBarTheme(
        data: NavigationBarThemeData(
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(color: AppColors.black);
            }
            return const TextStyle(color: AppColors.bgGray400);
          }),
        ),
        child: NavigationBar(
          selectedIndex: currentIndex,
          indicatorColor: Colors.transparent,
          backgroundColor: AppColors.background,
          height: AppSizes.radius6xl,
          elevation: 0,
          onDestinationSelected: (index) => context.go(_routes[index]),
          destinations: [
            NavigationDestination(
              icon: HugeIcon(
                icon: HugeIcons.strokeRoundedHome01,
                color: iconColor(0),
                size: 24,
              ),
              label: 'Home',
            ),
            NavigationDestination(
              icon: HugeIcon(
                icon: HugeIcons.strokeRoundedCreditCard,
                color: iconColor(1),
                size: 24,
              ),
              label: 'Card',
            ),
            NavigationDestination(
              icon: HugeIcon(
                icon: HugeIcons.strokeRoundedUserMultiple,
                color: iconColor(2),
                size: 24,
              ),
              label: 'Recipients',
            ),
            NavigationDestination(
              icon: HugeIcon(
                icon: HugeIcons.strokeRoundedArrowDataTransferDiagonal,
                color: iconColor(3),
                size: 24,
              ),
              label: 'Payments',
            ),
          ],
        ),
      ),
    );
  }
}
