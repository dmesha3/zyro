import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/features/auth/ui/controllers/auth_flow_controller.dart';
import 'package:zyro/src/features/auth/ui/widgets/splash_swipe_control.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  static const _revealDelay = Duration(seconds: 2);
  static const _requiredSwipeScreenFraction = 0.78;

  Timer? _revealTimer;
  double _swipeProgress = 0;
  bool _showSwipeControl = false;
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();
    ref.read(initialAuthRouteProvider.future);
    _revealTimer = Timer(_revealDelay, () {
      if (mounted) {
        setState(() => _showSwipeControl = true);
      }
    });
  }

  @override
  void dispose() {
    _revealTimer?.cancel();
    super.dispose();
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    if (!_showSwipeControl || _isNavigating) return;

    final requiredSwipeDistance =
        (MediaQuery.sizeOf(context).height * _requiredSwipeScreenFraction)
            .clamp(560.0, 760.0);
    final nextProgress =
        (_swipeProgress - (details.primaryDelta ?? 0) / requiredSwipeDistance)
            .clamp(0.0, 1.0);
    setState(() => _swipeProgress = nextProgress);

    if (nextProgress >= 1) {
      _goToNextRoute();
    }
  }

  void _handleDragEnd(DragEndDetails details) {
    if (_isNavigating || _swipeProgress >= 1) return;

    setState(() => _swipeProgress = 0);
  }

  Future<void> _goToNextRoute() async {
    if (_isNavigating) return;

    setState(() {
      _isNavigating = true;
      _swipeProgress = 1;
    });

    final nextRoute = await ref.read(initialAuthRouteProvider.future);
    if (mounted) context.go(nextRoute);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Stack(
          children: [
            const Center(
              child: Text(
                'Zyro',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 42,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            Positioned(
              left: 24,
              right: 24,
              bottom: -24,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 320),
                child: _showSwipeControl
                    ? SplashSwipeControl(
                        key: const ValueKey('splash-swipe-control'),
                        progress: _swipeProgress,
                        isNavigating: _isNavigating,
                        onVerticalDragUpdate: _handleDragUpdate,
                        onVerticalDragEnd: _handleDragEnd,
                      )
                    : const SizedBox.shrink(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
