import 'package:flutter/material.dart';
import '../bloc/dashboard_bloc.dart';
import 'stat_card.dart';

class PerformanceOverview extends StatelessWidget {
  final DashboardState state;

  const PerformanceOverview({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Performance Overview',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),
        StatCard(
          title: 'Total Revenue',
          value: state.revenue.isNotEmpty ? state.revenue : '\$0.00',
          icon: Icons.monetization_on_outlined,
          color: Colors.green,
        ),
        const SizedBox(height: 12),
        StatCard(
          title: 'Active Clients',
          value: '${state.activeClients}',
          icon: Icons.business_outlined,
          color: const Color(0xFF4F46E5),
        ),
        const SizedBox(height: 12),
        StatCard(
          title: 'Pending Tasks',
          value: '${state.pendingTasks}',
          icon: Icons.assignment_ind_outlined,
          color: Colors.amber,
        ),
        const SizedBox(height: 12),
        StatCard(
          title: 'Total Companies',
          value: '${state.totalCompanies}',
          icon: Icons.trending_up_outlined,
          color: Colors.teal,
        ),
      ],
    );
  }
}
