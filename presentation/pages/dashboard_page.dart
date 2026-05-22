import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/tittle_widget.dart';
import '../bloc/dashboard_bloc.dart';
import '../widgets/dashboard_loading.dart';
import '../widgets/performance_overview.dart';
import '../widgets/quick_actions.dart';
import '../widgets/recent_activity_stream.dart';
import '../widgets/upcoming_meetings.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: tittileWidget(text: 'CRM Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Color(0xFF4F46E5)),
            onPressed: () {
              context.read<DashboardBloc>().add(LoadDashboardEvent());
            },
          ),
        ],
        shape: Border(
          bottom: BorderSide(color: Colors.grey.shade100, width: 1),
        ),
      ),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const DashboardLoading();
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<DashboardBloc>().add(LoadDashboardEvent());
            },
            color: const Color(0xFF4F46E5),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PerformanceOverview(state: state),
                  const SizedBox(height: 28),
                  const QuickActions(),
                  const SizedBox(height: 28),
                  const UpcomingMeetings(),
                  const SizedBox(height: 28),
                  const RecentActivityStream(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
