import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

class PaymentDetailsTracking extends StatelessWidget {
  const PaymentDetailsTracking({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _TrackingItem(
          date: "Tuesday, May 6 at 5:53 PM",
          description: "You set up your transfer",
          isFirst: true,
        ),
        _TrackingItem(
          date: "Wednesday, May 7 at 9:15 AM",
          description: "Payment processing",
          isDashed: true,
        ),
        _TrackingItem(
          date: "Thursday, May 8 at 2:30 PM",
          description: "Transfer completed",
          isLast: true,
        ),
      ],
    );
  }
}

class _TrackingItem extends StatelessWidget {
  const _TrackingItem({
    required this.date,
    required this.description,
    this.isFirst = false,
    this.isLast = false,
    this.isDashed = false,
  });

  final String date;
  final String description;
  final bool isFirst;
  final bool isLast;
  final bool isDashed;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 20,
            child: Column(
              children: [
                if (!isFirst) _ConnectorLine(isDashed: isDashed),
                Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast) _ConnectorLine(isDashed: isDashed),
              ],
            ),
          ),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 2),
                Text(
                  date,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSizes.lg),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ConnectorLine extends StatelessWidget {
  const _ConnectorLine({this.isDashed = false});

  final bool isDashed;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: isDashed
          ? CustomPaint(
              painter: _DashedLinePainter(),
              child: const SizedBox(width: 1.5),
            )
          : Container(
              width: 1.5,
              color: AppColors.primary.withOpacity(0.4),
            ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary.withOpacity(0.4)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    const dashWidth = 4.0;
    const dashGap = 3.0;
    double startY = 0;
    while (startY < size.height) {
      canvas.drawLine(
        Offset(0, startY),
        Offset(0, (startY + dashWidth).clamp(0, size.height)),
        paint,
      );
      startY += dashWidth + dashGap;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
