// diary_provider.dart

import 'package:flutter/material.dart';
import '../models/diary_entry.dart';
import '../services/diary_storage.dart';

class DiaryProvider extends ChangeNotifier {
  final DiaryStorage storage = DiaryStorage();

  Map<String, DiaryEntry> entries = {};
  bool isLoading = true;

  int get minimumYear {
    if (entries.isEmpty) {
      return DateTime.now().year;
    }

    return entries.values
        .map((entry) => entry.date.year)
        .reduce((first, second) => first < second ? first : second);
  }

  Future<void> loadDiary() async {
    isLoading = true;
    notifyListeners();

    try {
      entries = await storage.loadDiary();
    } catch (error) {
      debugPrint('Could not load diary: $error');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Color? colourForDate(DateTime date) {
    final key = dateKey(date);
    return entries[key]?.colour;
  }

  bool hasEntry(DateTime date) {
    return entries.containsKey(dateKey(date));
  }

  Future<void> saveColour(DateTime date, Color colour) async {
    final entry = DiaryEntry(
      date: DateTime(date.year, date.month, date.day),
      colourHex: DiaryEntry.colourToHex(colour),
    );

    entries[entry.dateKey] = entry;
    notifyListeners();

    await storage.saveDiary(entries);
  }

  Future<void> removeColour(DateTime date) async {
    entries.remove(dateKey(date));
    notifyListeners();

    await storage.saveDiary(entries);
  }

  String dateKey(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }
}
