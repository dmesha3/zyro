import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/utils/currency_formatter.dart';
import 'package:zyro/src/core/widgets/app_card.dart';
import 'package:zyro/src/core/widgets/loading_view.dart';
import 'package:zyro/src/features/dashboard/ui/controllers/dashboard_controller.dart';
import 'package:zyro/src/features/dashboard/ui/widgets/app_bottom_navigation.dart';
import 'package:zyro/src/features/statistics/ui/widgets/statistics_card.dart';

class StatisticsScreen extends ConsumerWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(dashboardControllerProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Statistics')),
      body: summary.when(
        loading: () => const LoadingView(),
        error: (error, _) => Center(child: Text(error.toString())),
        data: (data) => ListView(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          children: [
            Text('Cashflow activity',
                style: Theme.of(context).textTheme.bodyMedium),
            Text(
              CurrencyFormatter.format(
                  data.monthlyIncome + data.monthlyExpense),
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: AppSizes.xl),
            StatisticsCard(categories: data.categories),
            const SizedBox(height: AppSizes.xl),
            AppCard(
              child: SizedBox(
                height: 220,
                child: LineChart(
                  LineChartData(
                    gridData: const FlGridData(show: false),
                    borderData: FlBorderData(show: false),
                    titlesData: const FlTitlesData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: [
                          for (final point in data.cashflow)
                            FlSpot(point.day.toDouble(), point.inflow),
                        ],
                        color: AppColors.primary,
                        barWidth: 4,
                        dotData: const FlDotData(show: false),
                      ),
                      LineChartBarData(
                        spots: [
                          for (final point in data.cashflow)
                            FlSpot(point.day.toDouble(), point.outflow),
                        ],
                        color: AppColors.warning,
                        barWidth: 4,
                        dotData: const FlDotData(show: false),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(currentIndex: 2),
    );
  }
}
