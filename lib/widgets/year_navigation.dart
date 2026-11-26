// year_navigation.dart

import 'package:flutter/material.dart';

class YearNavigation extends StatelessWidget {
  final int year;
  final bool canGoBack;
  final bool canGoForward;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const YearNavigation({
    super.key,
    required this.year,
    required this.canGoBack,
    required this.canGoForward,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 40,
          height: 44,
          child: IconButton(
            onPressed: canGoBack ? onPrevious : null,
            icon: const Icon(Icons.chevron_left),
            iconSize: 23,
            color: const Color(0xFF8A8378),
            disabledColor: const Color(0xFFE2DDD5),
            tooltip: 'previous year',
            padding: EdgeInsets.zero,
          ),
        ),
        SizedBox(
          width: 52,
          child: Center(
            child: Text(
              year.toString(),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFFA0998E),
              ),
            ),
          ),
        ),
        SizedBox(
          width: 40,
          height: 44,
          child: IconButton(
            onPressed: canGoForward ? onNext : null,
            icon: const Icon(Icons.chevron_right),
            iconSize: 23,
            color: const Color(0xFF8A8378),
            disabledColor: const Color(0xFFE2DDD5),
            tooltip: 'next year',
            padding: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }
}
