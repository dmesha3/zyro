import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

enum _TrackingStepStatus { done, current, future }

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
          status: _TrackingStepStatus.done,
          isFirst: true,
        ),
        _TrackingItem(
          date: "Tuesday, May 6 at 5:56 PM",
          description: "We received your TZS",
          status: _TrackingStepStatus.done,
          isFirst: true,
        ),
        _TrackingItem(
          date: "Wednesday, May 7 at 9:15 AM",
          description: "Payment processing",
          status: _TrackingStepStatus.current,
        ),
        _TrackingItem(
          date: "Thursday, May 8 at 2:30 PM",
          description: "We pay out your TZS",
          status: _TrackingStepStatus.future,
          isLast: true,
        ),
        _TrackingItem(
          date: "Thursday, May 8 at 2:30 PM",
          description: "9998880000 receives your TZS",
          status: _TrackingStepStatus.future,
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
    required this.status,
    this.isFirst = false,
    this.isLast = false,
  });

  final String date;
  final String description;
  final _TrackingStepStatus status;
  final bool isFirst;
  final bool isLast;

  Widget _buildIndicator() {
    switch (status) {
      case _TrackingStepStatus.done:
        return Container(
          width: 20,
          height: 20,
          decoration: const BoxDecoration(
            color: AppColors.background,
            shape: BoxShape.circle,
          ),
          child: const HugeIcon(
            icon: HugeIcons.strokeRoundedTick01,
            color: AppColors.secondary,
            size: 12,
          ),
        );
      case _TrackingStepStatus.current:
        return Container(
          width: 12,
          height: 12,
          decoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
        );
      case _TrackingStepStatus.future:
        return Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: AppColors.transparent,
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.primary.withOpacity(0.4),
              width: 1.5,
            ),
          ),
        );
    }
  }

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
                if (!isFirst) _ConnectorLine(status: status),
                _buildIndicator(),
                if (!isLast) _ConnectorLine(status: status),
              ],
            ),
          ),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 2),
                if (status == _TrackingStepStatus.done)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      date,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: AppColors.textSecondary),
                    ),
                  ),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: status == _TrackingStepStatus.current
                            ? FontWeight.w600
                            : null,
                      ),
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
  const _ConnectorLine({required this.status});

  final _TrackingStepStatus status;

  @override
  Widget build(BuildContext context) {
    final isDashed = status == _TrackingStepStatus.future;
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
