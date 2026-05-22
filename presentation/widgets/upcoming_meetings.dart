import 'package:flutter/material.dart';
import 'meeting_item.dart';

class UpcomingMeetings extends StatelessWidget {
  const UpcomingMeetings({super.key});

  @override
  Widget build(BuildContext context) {
    final mockMeetings = const [
      {
        'subject': 'Project Kickoff Demo',
        'company': 'Tesla Motors',
        'time': '10:30 AM',
        'duration': '45 mins',
        'platform': 'Zoom',
      },
      {
        'subject': 'Quarterly Business Review',
        'company': 'Apple Inc.',
        'time': '2:00 PM',
        'duration': '1 hr',
        'platform': 'Google Meet',
      },
      {
        'subject': 'Contract Negotiation',
        'company': 'Microsoft Corp.',
        'time': '4:30 PM',
        'duration': '30 mins',
        'platform': 'In Person',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Upcoming Meetings',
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
          itemCount: mockMeetings.length,
          itemBuilder: (context, index) {
            final meeting = mockMeetings[index];
            return MeetingItem(meeting: meeting);
          },
        ),
      ],
    );
  }
}
