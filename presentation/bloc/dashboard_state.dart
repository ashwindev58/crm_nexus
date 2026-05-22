part of 'dashboard_bloc.dart';

class DashboardState {
  final bool isLoading;

  final int totalCompanies;
  final String revenue;
  final int activeClients;
  final int pendingTasks;

  const DashboardState({
    this.isLoading = false,
    this.totalCompanies = 0,
    this.revenue = '',
    this.activeClients = 0,
    this.pendingTasks = 0,
  });

  DashboardState copyWith({
    bool? isLoading,
    int? totalCompanies,
    String? revenue,
    int? activeClients,
    int? pendingTasks,
  }) {
    return DashboardState(
      isLoading: isLoading ?? this.isLoading,
      totalCompanies:
          totalCompanies ?? this.totalCompanies,
      revenue: revenue ?? this.revenue,
      activeClients:
          activeClients ?? this.activeClients,
      pendingTasks:
          pendingTasks ?? this.pendingTasks,
    );
  }
}