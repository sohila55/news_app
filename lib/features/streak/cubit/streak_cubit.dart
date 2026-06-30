import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:news_app/features/reading_history/repository/reading_history_repository.dart';

part 'streak_state.dart';

class StreakCubit extends Cubit<StreakState> {
  final ReadingHistoryRepository _repository;

  StreakCubit({required ReadingHistoryRepository repository})
    : _repository = repository,
      super(StreakInitial());

  void loadStreak() {
    emit(StreakLoading());
    try {
      final streak = _repository.getStreak();

      emit(StreakLoaded(streak: streak));
    } catch (e) {
      emit(StreakError(message: e.toString()));
    }
  }
}
