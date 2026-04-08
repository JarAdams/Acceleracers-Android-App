import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _watchedDaysKey = 'watched_days';

  // Save a day as watched
  static Future<void> markDayWatched(int day) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> watched = prefs.getStringList(_watchedDaysKey) ?? [];
    if (!watched.contains(day.toString())) {
      watched.add(day.toString());
      await prefs.setStringList(_watchedDaysKey, watched);
    }
  }

  // Get all watched days as a Set of ints
  static Future<Set<int>> getWatchedDays() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> watched = prefs.getStringList(_watchedDaysKey) ?? [];
    return watched.map((d) => int.parse(d)).toSet();
  }
}
