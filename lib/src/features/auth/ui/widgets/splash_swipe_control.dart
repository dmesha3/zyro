import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';

// ignore_for_file: deprecated_member_use

class SplashSwipeControl extends StatelessWidget {
  const SplashSwipeControl({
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
    final screenHeight = MediaQuery.sizeOf(context).height;
    final topInset = MediaQuery.paddingOf(context).top;
    final railHeight = (screenHeight * 0.27).clamp(220.0, 270.0).toDouble();
    const railWidth = 132.0;
    const handleSize = 132.0;
    const handleInset = 10.0;
    const railPadding = 0.0;
    const bottomPeek = 32.0;
    const fillPhase = 0.38;
    const railColor = Color(0xFF062B00);
    const indicatorColor = Color(0xFF5E625A);

    final fillProgress = (progress / fillPhase).clamp(0.0, 1.0);
    final stretchProgress =
        ((progress - fillPhase) / (1 - fillPhase)).clamp(0.0, 1.0).toDouble();
    final maxRailHeight =
        (screenHeight - topInset - 40).clamp(railHeight, screenHeight);
    final stretchedRailHeight =
        railHeight + ((maxRailHeight - railHeight) * stretchProgress);
    final fillHeight = stretchProgress > 0
        ? stretchedRailHeight
        : handleSize + ((railHeight - handleSize - railPadding) * fillProgress);
    final handleBottom = railPadding +
        ((stretchedRailHeight - handleSize - (railPadding * 2)) * fillProgress);
    const handleInnerSize = handleSize - handleInset;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onVerticalDragUpdate: onVerticalDragUpdate,
      onVerticalDragEnd: onVerticalDragEnd,
      child: SizedBox(
        height: screenHeight,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: SizedBox(
            width: railWidth,
            height: stretchedRailHeight + bottomPeek,
            child: Stack(
              alignment: Alignment.bottomCenter,
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  bottom: -bottomPeek,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 120),
                    curve: Curves.easeOut,
                    width: railWidth,
                    height: stretchedRailHeight,
                    decoration: BoxDecoration(
                      color: railColor,
                      borderRadius: BorderRadius.circular(railWidth / 2),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -bottomPeek,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(railWidth / 2),
                    child: SizedBox(
                      width: railWidth,
                      height: stretchedRailHeight,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 120),
                          curve: Curves.easeOut,
                          width: railWidth,
                          height: fillHeight,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomLeft,
                              end: Alignment.topRight,
                              colors: [
                                const Color(0xFFFF4EA3).withOpacity(0.92),
                                const Color(0xFF74D7FF).withOpacity(0.9),
                                const Color(0xFFBD77FF).withOpacity(0.92),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 120),
                  curve: Curves.easeOut,
                  bottom: handleBottom,
                  child: SizedBox(
                    width: handleSize,
                    height: handleSize,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.bottomLeft,
                          end: Alignment.topRight,
                          colors: [
                            const Color(0xFFFF4EA3).withOpacity(0.92),
                            const Color(0xFF74D7FF).withOpacity(0.9),
                            const Color(0xFFBD77FF).withOpacity(0.92),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.pineTeal.withOpacity(0.22),
                            blurRadius: 24,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Container(
                          width: handleInnerSize,
                          height: handleInnerSize,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isNavigating
                                ? Icons.check_rounded
                                : Icons.keyboard_arrow_up_rounded,
                            color: railColor,
                            size: 78,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 22,
                  child: Container(
                    width: 140,
                    height: 6,
                    decoration: BoxDecoration(
                      color: indicatorColor,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
