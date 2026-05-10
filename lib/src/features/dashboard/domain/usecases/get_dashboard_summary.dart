import 'package:zyro/src/features/dashboard/domain/entities/finance_entities.dart';
import 'package:zyro/src/features/dashboard/domain/repositories/dashboard_repository.dart';

class GetDashboardSummary {
  const GetDashboardSummary(this._repository);

  final DashboardRepository _repository;

  Future<DashboardSummary> call() => _repository.getDashboard();
}
