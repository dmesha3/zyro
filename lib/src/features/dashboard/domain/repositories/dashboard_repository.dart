import 'package:zyro/src/features/dashboard/domain/entities/finance_entities.dart';

abstract class DashboardRepository {
  Future<DashboardSummary> getDashboard();
}
