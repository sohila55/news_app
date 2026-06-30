part of 'streak_cubit.dart';

sealed class StreakState extends Equatable {
  const StreakState();

  @override
  List<Object> get props => [];
}

final class StreakInitial extends StreakState {}

final class StreakLoading extends StreakState {}

final class StreakLoaded extends StreakState {
  final int streak;
  const StreakLoaded({required this.streak});
  @override
  List<Object> get props => [streak];
}

final class StreakError extends StreakState {
  final String message;
  const StreakError({required this.message});
  @override
  List<Object> get props => [message];
}
