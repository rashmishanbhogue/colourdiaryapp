// home_screen.dart

import 'package:flutter/material.dart';
import '../providers/diary_provider.dart';
import '../widgets/today_card.dart';
import '../widgets/year_navigation.dart';
import '../widgets/year_calendar.dart';
import '../widgets/colour_picker.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  late DiaryProvider diaryProvider;
  late int selectedYear;

  @override
  void initState() {
    super.initState();
    diaryProvider = DiaryProvider();
    selectedYear = DateTime.now().year;
    diaryProvider.loadDiary();
  }

  @override
  void dispose() {
    diaryProvider.dispose();
    super.dispose();
  }

  Future<void> openColourPicker(DateTime date) async {
    final previousColour = diaryProvider.colourForDate(date);

    final selectedColour = await showColourPickerSheet(
      context: context,
      initialColour: previousColour,
    );

    if (!mounted || selectedColour == null) return;

    await diaryProvider.saveColour(date, selectedColour);

    if (!mounted) return;

    ScaffoldMessenger.of(context).clearSnackBars();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFFF2EAFB),
        elevation: 3,
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Row(
          children: [
            const Expanded(
              child: Text(
                'colour saved',
                style: TextStyle(
                  color: Color(0xFF51445D),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            TextButton(
              onPressed: () async {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();

                if (previousColour == null) {
                  await diaryProvider.removeColour(date);
                } else {
                  await diaryProvider.saveColour(date, previousColour);
                }
              },
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF8863B5),
                minimumSize: Size.zero,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: VisualDensity.compact,
              ),
              child: const Text(
                'undo',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void changeYear(int difference) {
    final nextYear = selectedYear + difference;

    if (nextYear > DateTime.now().year) return;
    if (nextYear < diaryProvider.minimumYear) return;

    setState(() {
      selectedYear = nextYear;
    });
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    return AnimatedBuilder(
      animation: diaryProvider,
      builder: (context, child) {
        final todayColour = diaryProvider.colourForDate(today);

        return Scaffold(
          backgroundColor: const Color(0xFFFAF8F5),
          body: SafeArea(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'colour diary',
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2C2C2A),
                                letterSpacing: -0.4,
                              ),
                            ),
                            YearNavigation(
                              year: selectedYear,
                              canGoBack:
                                  selectedYear > diaryProvider.minimumYear,
                              canGoForward: selectedYear < DateTime.now().year,
                              onPrevious: () => changeYear(-1),
                              onNext: () => changeYear(1),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        TodayCard(
                          date: today,
                          colour: todayColour,
                          onTap: () => openColourPicker(today),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'this year',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2C2C2A),
                              ),
                            ),
                            Text(
                              '${diaryProvider.entries.values.where((entry) => entry.date.year == selectedYear).length} days logged',
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFFA0998E),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        YearCalendar(
                          year: selectedYear,
                          entries: diaryProvider.entries,
                          onDateTap: openColourPicker,
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
