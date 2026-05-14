import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/features/auth/ui/controllers/auth_flow_controller.dart';

// ignore_for_file: deprecated_member_use

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  static const _revealDelay = Duration(seconds: 2);
  static const _swipeThreshold = 0.75;
  static const _swipeDistance = 128.0;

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

    final nextProgress =
        (_swipeProgress - (details.primaryDelta ?? 0) / _swipeDistance)
            .clamp(0.0, 1.0);
    setState(() => _swipeProgress = nextProgress);

    if (nextProgress >= _swipeThreshold) {
      _goToNextRoute();
    }
  }

  void _handleDragEnd(DragEndDetails details) {
    if (_isNavigating || _swipeProgress >= _swipeThreshold) return;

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
      backgroundColor: AppColors.pineTeal,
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
              bottom: 24,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 320),
                child: _showSwipeControl
                    ? _SplashSwipeControl(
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

class _SplashSwipeControl extends StatelessWidget {
  const _SplashSwipeControl({
    super.key,
    required this.progress,
    required this.isNavigating,
    required this.onVerticalDragUpdate,
    required this.onVerticalDragEnd,
  });

  final double progress;
  final bool isNavigating;
  final ValueChanged<DragUpdateDetails> onVerticalDragUpdate;
  final ValueChanged<DragEndDetails> onVerticalDragEnd;

  @override
  Widget build(BuildContext context) {
    final verticalOffset = -64 * progress;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onVerticalDragUpdate: onVerticalDragUpdate,
      onVerticalDragEnd: onVerticalDragEnd,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, verticalOffset, 0),
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
        decoration: BoxDecoration(
          color: AppColors.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColors.white.withOpacity(0.2)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              width: 48,
              height: 5,
              decoration: BoxDecoration(
                color: AppColors.white.withOpacity(0.72 + (progress * 0.28)),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(height: 16),
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppColors.white.withOpacity(0.16),
                    shape: BoxShape.circle,
                  ),
                ),
                Container(
                  width: 72,
                  height: 72 * progress,
                  decoration: BoxDecoration(
                    color: AppColors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(36),
                  ),
                ),
                Icon(
                  isNavigating ? Icons.check_rounded : Icons.keyboard_arrow_up,
                  color: progress > 0.45
                      ? AppColors.pineTeal
                      : AppColors.white.withOpacity(0.95),
                  size: 38,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              isNavigating ? 'Opening' : 'Swipe up',
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              '${(progress * 100).round()}%',
              style: TextStyle(
                color: AppColors.white.withOpacity(0.72),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
