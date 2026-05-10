import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/src/features/dashboard/data/repositories/mock_dashboard_repository.dart';
import 'package:zyro/src/features/dashboard/domain/entities/finance_entities.dart';

final dashboardControllerProvider =
    FutureProvider<DashboardSummary>((ref) async {
  return ref.watch(getDashboardSummaryProvider).call();
});
