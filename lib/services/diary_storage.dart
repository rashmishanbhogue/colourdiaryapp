// diary_storage.dart

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/diary_entry.dart';

class DiaryStorage {
  static const String storageKey = 'diary';

  Future<Map<String, DiaryEntry>> loadDiary() async {
    final preferences = await SharedPreferences.getInstance();

    final rawData = preferences.getString(storageKey);

    if (rawData == null || rawData.isEmpty) {
      return {};
    }

    try {
      final decodedData = jsonDecode(rawData);

      if (decodedData is! Map<String, dynamic>) {
        return {};
      }

      final Map<String, DiaryEntry> entries = {};

      decodedData.forEach((storedDateKey, colourHex) {
        if (colourHex is! String || !DiaryEntry.isValidHex(colourHex)) {
          return;
        }

        final date = DateTime.tryParse(storedDateKey);

        if (date == null || storedDateKey != dateKey(date)) {
          return;
        }

        entries[storedDateKey] = DiaryEntry(
          date: date,
          colourHex: colourHex.startsWith('#') ? colourHex : '#$colourHex',
        );
      });

      return entries;
    } on FormatException {
      return {};
    }
  }

  Future<void> saveDiary(Map<String, DiaryEntry> entries) async {
    final preferences = await SharedPreferences.getInstance();

    final Map<String, String> data = {};

    entries.forEach((storedDateKey, entry) {
      data[storedDateKey] = entry.colourHex;
    });

    await preferences.setString(storageKey, jsonEncode(data));
  }

  Future<void> saveEntry(DiaryEntry entry) async {
    final entries = await loadDiary();

    entries[entry.dateKey] = entry;

    await saveDiary(entries);
  }

  String dateKey(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }
}
