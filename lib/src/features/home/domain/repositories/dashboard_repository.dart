import 'package:zyro/src/features/home/domain/entities/finance_entities.dart';

abstract class DashboardRepository {
  Future<DashboardSummary> getDashboard();
}
