import 'package:shared_preferences/shared_preferences.dart';

class StreakService {
  static const String streakKey = "streak";
  static const String lastDateKey = "last_open_date";

  static Future<int> updateStreak() async {
    final prefs = await SharedPreferences.getInstance();

    int streak = prefs.getInt(streakKey) ?? 0;
    String? lastDateString = prefs.getString(lastDateKey);

    DateTime today = DateTime.now();
    DateTime todayDate = DateTime(today.year, today.month, today.day);

    if (lastDateString != null) {
      DateTime lastDate = DateTime.parse(lastDateString);

      int difference = todayDate.difference(lastDate).inDays;

      if (difference == 0) {
      } else if (difference == 1) {
        streak += 1;
      } else {
        streak = 0;
      }
    } else {
      streak = 1;
    }

    // updated values
    await prefs.setInt(streakKey, streak);
    await prefs.setString(lastDateKey, todayDate.toIso8601String());

    return streak;
  }

  static Future<int> getStreak() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(streakKey) ?? 0;
  }
}
