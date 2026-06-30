import 'package:news_app/core/models/article.dart';
import 'package:news_app/features/reading_history/models/reading_history_model.dart';
import 'package:news_app/features/reading_history/services/reading_history_cache_services.dart';
import 'package:news_app/features/reading_history/services/reading_history_services.dart';
import 'package:news_app/features/streak/services/streak_services.dart';

abstract class ReadingHistoryRepository {
  void startReading(Article article);
  Future<ReadingHistoryModel?> endReading();
  List<ReadingHistoryModel> getHistory();
  void clearHistory();
  void removeSession(String articleId);
  int getStreak();
}

class ReadingHistoryRepositoryImpl implements ReadingHistoryRepository {
  final ReadingHistoryCacheService _readingCacheService;
  final ReadingHistoryServices _readingServices;
  final StreakServices _streakServices;
  ReadingHistoryRepositoryImpl({
    required ReadingHistoryCacheService readingCacheService,
    required ReadingHistoryServices readingServices,
    required StreakServices streakService,
  }) : _readingCacheService = readingCacheService,
       _readingServices = readingServices,
       _streakServices = streakService;

  @override
  void clearHistory() {
    _readingCacheService.clearBox();
  }

  @override
  Future<ReadingHistoryModel?> endReading() async {
    final result = _readingServices.endReadingSession();
    if (result == null) {
      return null;
    } else {
      await _readingCacheService.saveSession(result);
      return result;
    }
  }

  @override
  List<ReadingHistoryModel> getHistory() {
    return _readingCacheService.getSessions();
  }

  @override
  void removeSession(String articleId) {
    _readingCacheService.deleteSession(articleId);
  }

  @override
  void startReading(Article article) {
    _readingServices.startReadingSession(article);
  }

  @override
  int getStreak() {
    final history = _readingCacheService.getSessions();
    final streak = _streakServices.calculateStreak(history);
    return streak;
  }
}
