import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/features/auth/ui/controllers/auth_flow_controller.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  String? _route;
  bool _minimumElapsed = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), _onMinimumElapsed);
  }

  void _onMinimumElapsed() {
    if (!mounted) return;
    setState(() => _minimumElapsed = true);
    _navigateIfReady();
  }

  void _onRouteReady(String route) {
    _route = route;
    _navigateIfReady();
  }

  void _navigateIfReady() {
    if (_route != null && _minimumElapsed && mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) context.go(_route!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(initialAuthRouteProvider, (previous, next) {
      next.whenData(_onRouteReady);
    });

    return const Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Text(
          'Zyro',
          style: TextStyle(
            color: AppColors.black,
            fontSize: 42,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}
