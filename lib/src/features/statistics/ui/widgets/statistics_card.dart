import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_card.dart';
import 'package:zyro/src/features/dashboard/domain/entities/finance_entities.dart';

class StatisticsCard extends StatelessWidget {
  const StatisticsCard({required this.categories, super.key});

  final List<SpendingCategory> categories;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Expense summary',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSizes.lg),
          SizedBox(
            height: 180,
            child: PieChart(
              PieChartData(
                sectionsSpace: 3,
                centerSpaceRadius: 34,
                sections: [
                  for (final category in categories)
                    PieChartSectionData(
                      value: category.percent,
                      color: category.color,
                      radius: 58,
                      title: '${category.percent.toStringAsFixed(0)}%',
                      titleStyle: const TextStyle(
                        color: AppColors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSizes.lg),
          for (final category in categories) ...[
            Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: category.color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: AppSizes.sm),
                Expanded(child: Text(category.name)),
                Text('${category.percent.toStringAsFixed(0)}%'),
              ],
            ),
            const SizedBox(height: AppSizes.sm),
          ],
        ],
      ),
    );
  }
}
