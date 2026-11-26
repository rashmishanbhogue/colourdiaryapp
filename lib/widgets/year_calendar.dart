// year_calendar.dart

import 'package:flutter/material.dart';
import '../models/diary_entry.dart';

class YearCalendar extends StatelessWidget {
  final int year;
  final Map<String, DiaryEntry> entries;
  final ValueChanged<DateTime> onDateTap;

  const YearCalendar({
    super.key,
    required this.year,
    required this.entries,
    required this.onDateTap,
  });

  static const List<String> monthLabels = [
    'jan',
    'feb',
    'mar',
    'apr',
    'may',
    'jun',
    'jul',
    'aug',
    'sep',
    'oct',
    'nov',
    'dec',
  ];

  String dateKey(DateTime date) {
    final yearText = date.year.toString().padLeft(4, '0');
    final monthText = date.month.toString().padLeft(2, '0');
    final dayText = date.day.toString().padLeft(2, '0');

    return '$yearText-$monthText-$dayText';
  }

  int daysInMonth(int month) {
    return DateTime(year, month + 1, 0).day;
  }

  bool isFutureDate(DateTime date) {
    final today = DateTime.now();
    final currentDate = DateTime(today.year, today.month, today.day);

    return date.isAfter(currentDate);
  }

  Widget buildDayCell(int month, int day) {
    final date = DateTime(year, month + 1, day);
    final entry = entries[dateKey(date)];
    final isFuture = isFutureDate(date);

    final today = DateTime.now();
    final isToday =
        date.year == today.year &&
        date.month == today.month &&
        date.day == today.day;

    if (isFuture) {
      return SizedBox(
        height: 30,
        child: Center(
          child: Container(
            width: 17,
            height: 17,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFE6DFD3), width: 1.2),
            ),
          ),
        ),
      );
    }

    return SizedBox(
      height: 30,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onDateTap(date),
          customBorder: const CircleBorder(),
          child: Center(
            child: Container(
              width: 17,
              height: 17,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: entry?.colour ?? const Color(0xFFEDE8E0),
                border: entry == null
                    ? Border.all(color: const Color(0xFFE5DED4), width: 0.7)
                    : null,
                boxShadow: isToday
                    ? [
                        BoxShadow(
                          color: const Color(0xFF2C2C2A).withValues(alpha: 0.9),
                          spreadRadius: 1.5,
                          blurRadius: 0,
                        ),
                      ]
                    : null,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: List.generate(
            12,
            (index) => Expanded(
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    monthLabels[index],
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFFA0998E),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Column(
          children: List.generate(31, (dayIndex) {
            final day = dayIndex + 1;

            return Row(
              children: List.generate(12, (monthIndex) {
                final month = monthIndex + 1;

                if (day > daysInMonth(month)) {
                  return const Expanded(child: SizedBox(height: 30));
                }

                return Expanded(child: buildDayCell(monthIndex, day));
              }),
            );
          }),
        ),
      ],
    );
  }
}
