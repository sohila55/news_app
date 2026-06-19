part of 'favorites_cubit.dart';

class FavoritesState extends Equatable {
  const FavoritesState();
  @override
  List<Object?> get props => [];
}

final class FavoritesInitial extends FavoritesState {}

// ─── Favorite Page states ───────────────────────────
final class FavoriteLoading extends FavoritesState {}

final class FavoriteLoaded extends FavoritesState {
  final List<Article> article;
  const FavoriteLoaded({required this.article});
  @override
  List<Object?> get props => [article]; // ← Bloc uses this to detect change
}

final class FavoriteError extends FavoritesState {
  final String messege;
  const FavoriteError({required this.messege});
  @override
  List<Object?> get props => [messege]; // ← Bloc uses this to detect change
}
