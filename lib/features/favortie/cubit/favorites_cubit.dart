import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/article.dart';
import 'package:news_app/features/favortie/services/favorite_services.dart';

part 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(FavoritesInitial());

  final favService = FavoriteHiveServices();

  void getFavorites() {
    try {
      emit(FavoriteLoading());
      final favorites = favService.loadFavorites();

      emit(FavoriteLoaded(article: favorites));
    } catch (e) {
      emit(FavoriteError(messege: e.toString()));
    }
  }

  bool isFavorite(String url) {
    return favService.isFavorite(url);
  }

  void toggleFavorites(Article article) {
    try {
      final isFav = isFavorite(article.url ?? '');
      if (isFav) {
        favService.removeFavorites(article.url ?? '');
      } else {
        favService.addFavorites(article);
      }

      final updated = favService.loadFavorites();
      emit(FavoriteLoaded(article: updated));
    } catch (e) {
      emit(FavoriteError(messege: e.toString()));
    }
  }
}
