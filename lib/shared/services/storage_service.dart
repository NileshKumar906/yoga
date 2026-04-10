import 'package:shared_preferences/shared_preferences.dart';

class StreakService {
  static const String key = "completed_dates";

  /// 📅 Get all completed dates
  static Future<List<String>> getCompletedDates() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(key) ?? [];
  }

  /// ✅ Mark today as completed
  static Future<void> markTodayDone() async {
    final prefs = await SharedPreferences.getInstance();
    final dates = prefs.getStringList(key) ?? [];

    final today = DateTime.now().toIso8601String().split('T')[0];

    if (!dates.contains(today)) {
      dates.add(today);
      await prefs.setStringList(key, dates);
    }
  }

  /// 🔥 Calculate streak
  static Future<int> getStreak() async {
    final dates = await getCompletedDates();

    int streak = 0;
    DateTime current = DateTime.now();

    while (true) {
      final formatted =
      current.toIso8601String().split('T')[0];

      if (dates.contains(formatted)) {
        streak++;
        current = current.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }

    return streak;
  }
}