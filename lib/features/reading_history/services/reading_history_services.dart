import 'package:get/get_utils/get_utils.dart';
import 'package:news_app/core/models/article.dart';
import 'package:news_app/features/reading_history/models/reading_history_model.dart';

abstract class ReadingHistoryServices {
  void startReadingSession(Article article);
  ReadingHistoryModel? endReadingSession();
  Duration calculateReadingDuration();
  bool isValidReadingSession(Duration duration);
  ReadingHistoryModel buildReadingHistory(Duration duration);
  void resetSession();
  bool hasActiveSession();
}

class ReadingHistoryServicesImpl extends ReadingHistoryServices {
  DateTime? _startTime;
  Article? _currentArticle;
  final String userId;
  ReadingHistoryServicesImpl({required this.userId});

  @override
  void startReadingSession(Article article) {
    if (hasActiveSession()) {
      endReadingSession();
    }
    _startTime = DateTime.now();
    _currentArticle = article;
  }

  @override
  Duration calculateReadingDuration() {
    final DateTime endTime = DateTime.now();

    final duration = endTime.difference(_startTime!);
    return duration;
  }

  @override
  ReadingHistoryModel? endReadingSession() {
    if (hasActiveSession()) {
      final duration = calculateReadingDuration();

      if (isValidReadingSession(duration)) {
        final readHistory = buildReadingHistory(duration);
        resetSession();
        return readHistory;
      } else {
        resetSession();
        return null;
      }
    } else {
      return null;
    }
  }

  @override
  bool isValidReadingSession(Duration duration) {
    final limit = 30.seconds;
    return duration >= limit;
  }

  @override
  void resetSession() {
    _startTime = null;
    _currentArticle = null;
  }

  @override
  ReadingHistoryModel buildReadingHistory(Duration duration) {
    final Article article = _currentArticle!;
    return ReadingHistoryModel(
      userId: userId,
      articleId: article.url ?? '',
      title: article.title ?? '',
      image: article.urlToImage ?? '',
      openedAt: _startTime ?? DateTime.now(),
      readingMinutes: duration.inMinutes,
    );
  }

  @override
  bool hasActiveSession() {
    if (_startTime == null || _currentArticle == null) {
      return false;
    } else {
      return true;
    }
  }
}
