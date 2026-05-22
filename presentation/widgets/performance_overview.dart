import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/routes/route_name.dart';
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
    final statItems = [
      {
        'title': 'Total Revenue',
        'value': state.revenue.isNotEmpty ? state.revenue : '\$0.00',
        'icon': Icons.monetization_on_outlined,
        'color': Colors.green,
      },
      {
        'title': 'Active Clients',
        'value': '${state.activeClients}',
        'icon': Icons.business_outlined,
        'color': const Color(0xFF4F46E5),
      },
      {
        'title': 'Pending Tasks',
        'value': '${state.pendingTasks}',
        'icon': Icons.assignment_ind_outlined,
        'color': Colors.amber.shade700,
      },
      {
        'title': 'Total Companies',
        'value': '${state.totalCompanies}',
        'icon': Icons.trending_up_outlined,
        'color': Colors.teal,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       
        LayoutBuilder(
          builder: (context, constraints) {
            // Desktop & Wide Tablet View (Single 4-column row)
            if (constraints.maxWidth > 720) {
              return Row(
                children: [
                  Expanded(
                    child: StatCard(
                      title: statItems[0]['title'] as String,
                      value: statItems[0]['value'] as String,
                      icon: statItems[0]['icon'] as IconData,
                      color: statItems[0]['color'] as Color,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      title: statItems[1]['title'] as String,
                      value: statItems[1]['value'] as String,
                      icon: statItems[1]['icon'] as IconData,
                      color: statItems[1]['color'] as Color,
                      onTap: () => context.push(RouteNames.companies),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      title: statItems[2]['title'] as String,
                      value: statItems[2]['value'] as String,
                      icon: statItems[2]['icon'] as IconData,
                      color: statItems[2]['color'] as Color,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      title: statItems[3]['title'] as String,
                      value: statItems[3]['value'] as String,
                      icon: statItems[3]['icon'] as IconData,
                      color: statItems[3]['color'] as Color,
                      onTap: () => context.push(RouteNames.companies),
                    ),
                  ),
                ],
              );
            }

            // Mobile & Compact View (2 columns x 2 rows)
            return Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: StatCard(
                        title: statItems[0]['title'] as String,
                        value: statItems[0]['value'] as String,
                        icon: statItems[0]['icon'] as IconData,
                        color: statItems[0]['color'] as Color,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StatCard(
                        title: statItems[1]['title'] as String,
                        value: statItems[1]['value'] as String,
                        icon: statItems[1]['icon'] as IconData,
                        color: statItems[1]['color'] as Color,
                        onTap: () => context.push(RouteNames.companies),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: StatCard(
                        title: statItems[2]['title'] as String,
                        value: statItems[2]['value'] as String,
                        icon: statItems[2]['icon'] as IconData,
                        color: statItems[2]['color'] as Color,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StatCard(
                        title: statItems[3]['title'] as String,
                        value: statItems[3]['value'] as String,
                        icon: statItems[3]['icon'] as IconData,
                        color: statItems[3]['color'] as Color,
                        onTap: () => context.push(RouteNames.companies),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
