import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/features/auth/ui/controllers/auth_flow_controller.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(initialAuthRouteProvider, (previous, next) {
      next.whenData((route) => context.go(route));
    });

    return const Scaffold(
      backgroundColor: AppColors.secondary,
      body: Center(
        child: Text(
          'Zyro',
          style: TextStyle(
            color: AppColors.white,
            fontSize: 42,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}
