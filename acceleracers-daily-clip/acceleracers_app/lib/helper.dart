class Helper {
  static int getDayOfYear() {
    final now = DateTime.now();
    final startOfYear = DateTime(now.year, 1, 1);
    return now.difference(startOfYear).inDays + 1;
  }
}
//we can youse helper.getDayOfYear() to get the current day of the year as an INT/365. plan to use this for easy video selection with the daily feature.