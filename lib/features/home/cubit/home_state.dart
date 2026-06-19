part of 'home_cubit.dart';

class HomeState {}

final class HomeInitial extends HomeState {}

class TopHeadLineNewsLoading extends HomeState {
  TopHeadLineNewsLoading();
}

class TopHeadLineNewsLoaded extends HomeState {
  final List<Article>? articles;
  TopHeadLineNewsLoaded(this.articles);
}

class TopHeadLineNewsError extends HomeState {
  final String errorMessage;
  TopHeadLineNewsError({required this.errorMessage});
}

class RecommendedNewsLoading extends HomeState {
  RecommendedNewsLoading();
}

class RecommendedNewsLoaded extends HomeState {
  final List<Article>? articles;
  RecommendedNewsLoaded(this.articles);
}

class RecommendedNewsError extends HomeState {
  final String message;
  RecommendedNewsError(this.message);
}

class FavoriteLoading extends HomeState {}

class FavoriteAdded extends HomeState {
  final Article article;
  FavoriteAdded(this.article);
}

class FavoriteRemoved extends HomeState {}

class FavoriteError extends HomeState {
  final String error;
  FavoriteError(this.error);
}
