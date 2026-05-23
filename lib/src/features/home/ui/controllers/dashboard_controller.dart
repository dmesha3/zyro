import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/src/features/home/data/repositories/mock_dashboard_repository.dart';
import 'package:zyro/src/features/home/domain/entities/finance_entities.dart';

final dashboardControllerProvider =
    FutureProvider<DashboardSummary>((ref) async {
  return ref.watch(getDashboardSummaryProvider).call();
});
