import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc
    extends Bloc<DashboardEvent, DashboardState> {

  DashboardBloc()
      : super(const DashboardState()) {

    on<LoadDashboardEvent>(
      _onLoadDashboard,
    );
  }

  Future<void> _onLoadDashboard(
    LoadDashboardEvent event,
    Emitter<DashboardState> emit,
  ) async {

    emit(
      state.copyWith(
        isLoading: true,
      ),
    );

    await Future.delayed(
      const Duration(seconds: 2),
    );

    emit(
      state.copyWith(
        isLoading: false,
        totalCompanies: 1284,
        revenue: '\$124.5k',
        activeClients: 452,
        pendingTasks: 18,
      ),
    );
  }
}