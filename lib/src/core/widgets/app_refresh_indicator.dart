import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';

class AppRefreshIndicator extends StatelessWidget {
  const AppRefreshIndicator({
    required this.onRefresh,
    required this.child,
    super.key,
  });

  final Future<void> Function() onRefresh;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CustomRefreshIndicator(
      onRefresh: onRefresh,
      builder: (context, child, controller) {
        return Stack(
          children: [
            if (!controller.isIdle)
              Positioned(
                top: 35.0 * controller.value,
                left: 0,
                right: 0,
                child: Center(
                  child: Opacity(
                    opacity: controller.value.clamp(0.0, 1.0),
                    child: Transform.rotate(
                      angle: controller.value * 6.28,
                      child: const HugeIcon(
                        icon: HugeIcons.strokeRoundedLoading03,
                        color: AppColors.textPrimary,
                        size: 30,
                      ),
                    ),
                  ),
                ),
              ),
            Transform.translate(
              offset: Offset(0, 80.0 * controller.value),
              child: child,
            ),
          ],
        );
      },
      child: child,
    );
  }
}
