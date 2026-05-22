import 'package:flutter/material.dart';

class MeetingItem extends StatelessWidget {
  final Map<String, dynamic> meeting;

  const MeetingItem({
    super.key,
    required this.meeting,
  });

  @override
  Widget build(BuildContext context) {
    final String subject = meeting['subject'] ?? '';
    final String company = meeting['company'] ?? '';
    final String time = meeting['time'] ?? '';
    final String duration = meeting['duration'] ?? '';
    final String platform = meeting['platform'] ?? 'Google Meet';
    
    Color badgeColor;
    switch (platform.toLowerCase()) {
      case 'google meet':
        badgeColor = const Color(0xFF4F46E5);
        break;
      case 'zoom':
        badgeColor = Colors.blue;
        break;
      case 'in person':
        badgeColor = Colors.green;
        break;
      default:
        badgeColor = Colors.grey;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Letter Avatar
          CircleAvatar(
            radius: 20,
            backgroundColor: badgeColor.withValues(alpha: 0.1),
            child: Text(
              company.isNotEmpty ? company[0].toUpperCase() : 'M',
              style: TextStyle(
                color: badgeColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Info Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subject,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  company,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 14, color: Colors.black38),
                    const SizedBox(width: 4),
                    Text(
                      '$time ($duration)',
                      style: const TextStyle(
                        color: Colors.black38,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: badgeColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              platform,
              style: TextStyle(
                color: badgeColor,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
