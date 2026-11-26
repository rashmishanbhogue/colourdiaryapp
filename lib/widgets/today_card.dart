// today_card.dart

import 'package:flutter/material.dart';

class TodayCard extends StatelessWidget {
  final DateTime date;
  final Color? colour;
  final VoidCallback onTap;

  const TodayCard({
    super.key,
    required this.date,
    required this.colour,
    required this.onTap,
  });

  String get dateLabel {
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];

    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    final weekday = weekdays[date.weekday - 1];
    final month = months[date.month - 1];

    return '$weekday ${date.day} $month';
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFEDE8E0)),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colour ?? Colors.transparent,
                  border: colour == null
                      ? Border.all(color: const Color(0xFFD8D0C4), width: 1.8)
                      : Border.all(color: Colors.black.withValues(alpha: 0.06)),
                ),
                child: colour == null
                    ? const Icon(Icons.add, color: Color(0xFFA0998E), size: 25)
                    : null,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dateLabel.toLowerCase(),
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFFA0998E),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      colour == null
                          ? "tap the circle to pick today's colour"
                          : "today's colour is saved",
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.3,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2C2C2A),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.chevron_right,
                color: Color(0xFFA0998E),
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
