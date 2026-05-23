import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';

class HugeIconCloseButton extends StatelessWidget {
  const HugeIconCloseButton({
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.size,
    required this.strokeWidth,
    required this.onPressed,
    super.key,
  });

  final List<List<dynamic>> icon;
  final String tooltip;
  final Color color;
  final double size;
  final double strokeWidth;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    const double internalPadding = 18.0;
    final double totalSize = size + internalPadding;

    return Container(
      height: totalSize,
      width: totalSize,
      decoration: BoxDecoration(
        color: AppColors.black.withAlpha((0.05 * 255).toInt()),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: onPressed,
        tooltip: tooltip,
        padding: EdgeInsets.zero,
        icon: HugeIcon(
          icon: icon,
          color: color.withAlpha((0.8 * 255).toInt()),
          size: size,
        ),
      ),
    );
  }
}
