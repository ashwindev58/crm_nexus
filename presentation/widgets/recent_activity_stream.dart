import 'package:flutter/material.dart';
import 'activity_item.dart';

class RecentActivityStream extends StatelessWidget {
  const RecentActivityStream({super.key});

  @override
  Widget build(BuildContext context) {
    final mockActivities = const [
      {
        'title': 'Acme Corp Updated',
        'description': 'Upgraded plan to Enterprise Tier',
        'time': '10 mins ago',
        'icon': 'business',
      },
      {
        'title': 'New Lead Registered',
        'description': 'Sarah Jenkins from TechFlow Inc.',
        'time': '1 hour ago',
        'icon': 'person_add',
      },
      {
        'title': 'Invoice Paid',
        'description': '\$4,500.00 received from Alpha Ltd.',
        'time': '3 hours ago',
        'icon': 'monetization_on',
      },
      {
        'title': 'Meeting Scheduled',
        'description': 'Demo call scheduled with ByteCore',
        'time': '5 hours ago',
        'icon': 'calendar_today',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Activity Stream',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1B1B1B),
            letterSpacing: 0.3,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: mockActivities.length,
          itemBuilder: (context, index) {
            final activity = mockActivities[index];
            return ActivityItem(activity: activity);
          },
        ),
      ],
    );
  }
}
