import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/article.dart';
import 'package:news_app/features/reading_history/models/reading_history_model.dart';
import 'package:news_app/features/reading_history/repository/reading_history_repository.dart';
import 'package:news_app/features/reading_history/services/reading_history_cache_services.dart';
import 'package:news_app/features/reading_history/services/reading_history_services.dart';
import 'package:news_app/features/streak/services/streak_services.dart';

part 'reading_history_state.dart';

class ReadingHistoryCubit extends Cubit<ReadingHistoryState> {
  late final ReadingHistoryRepository _repository;

  ReadingHistoryCubit({required String userId})
    : super(ReadingHistoryInitial()) {
    _repository = ReadingHistoryRepositoryImpl(
      readingCacheService: ReadingHistoryCacheServiceImpl(uid: userId),
      readingServices: ReadingHistoryServicesImpl(userId: userId),
      streakService: StreakServicesImpl(),
    );
  }

  void startSession(Article article) {
    _repository.startReading(article);
  }

  Future<void> finishSession() async {
    emit(ReadingHistoryLoading());
    try {
      await _repository.endReading();
      final history = _repository.getHistory();

      emit(ReadingHistoryLoaded(readingHistory: history));
    } catch (e) {
      emit(ReadingHistoryError(message: e.toString()));
    }
  }

  void loadHistory() {
    emit(ReadingHistoryLoading());
    try {
      final history = _repository.getHistory();
      emit(ReadingHistoryLoaded(readingHistory: history));
    } catch (e) {
      emit(ReadingHistoryError(message: e.toString()));
    }
  }

  void deleteArticle(String articleId) {
    emit(ReadingHistoryLoading());

    try {
      _repository.removeSession(articleId);

      loadHistory();
    } catch (e) {
      emit(ReadingHistoryError(message: e.toString()));
    }
  }

  void clearHistory() {
    emit(ReadingHistoryLoading());

    try {
      _repository.clearHistory();

      emit(ReadingHistoryLoaded(readingHistory: []));
    } catch (e) {
      emit(ReadingHistoryError(message: e.toString()));
    }
  }

  // Computed: total reading minutes across all history
  int get totalReadingMinutes {
    if (state is ReadingHistoryLoaded) {
      return (state as ReadingHistoryLoaded).readingHistory.fold(
        0,
        (sum, item) => sum + item.readingMinutes,
      );
    }
    return 0;
  }

  // inside ReadingHistoryCubit
  ReadingHistoryRepository get repository => _repository;
}
