part of 'reading_history_cubit.dart';

class ReadingHistoryState extends Equatable {
  const ReadingHistoryState();

  @override
  List<Object> get props => [];
}

final class ReadingHistoryInitial extends ReadingHistoryState {}

final class ReadingHistoryLoading extends ReadingHistoryState {}

final class ReadingHistoryLoaded extends ReadingHistoryState {
  final List<ReadingHistoryModel> readingHistory;
  const ReadingHistoryLoaded({required this.readingHistory});
  @override
  List<Object> get props => [readingHistory];
}

final class ReadingHistoryError extends ReadingHistoryState {
  final String message;
  const ReadingHistoryError({required this.message});
  @override
  List<Object> get props => [message];
}
