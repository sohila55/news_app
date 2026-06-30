import 'package:news_app/features/reading_history/models/reading_history_model.dart';

abstract class StreakServices {
  int calculateStreak(List<ReadingHistoryModel> history);
}

class StreakServicesImpl extends StreakServices {
  @override
  int calculateStreak(List<ReadingHistoryModel> history) {
    print('calculateStreak called with ${history.length} items');
    // 1. build uniqueDays
    final uniqueDays = history.map((session) {
      final d = session.openedAt;
      return DateTime(d.year, d.month, d.day);
    }).toSet();
    // 2. set checkDay = today
    var today = DateTime.now();
    var checkDay = DateTime(today.year, today.month, today.day);

    // 3. set streak = 0
    int streak = 0;
    print('uniqueDays: $uniqueDays');
    print('todayStripped: $checkDay');
    final maxDays = uniqueDays.length;
    // 4. while loop
    while (uniqueDays.contains(checkDay) && streak <= maxDays) {
      print('loop iteration — todayStripped: $checkDay, streak: $streak');

      streak++;
      checkDay = checkDay.subtract(Duration(days: 1));
    }
    print(streak);
    return streak;
    // 5. return streak
  }
}
