import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:news_app/features/favortie/services/favorite_services.dart';
import 'package:news_app/features/home/models/news_api_response.dart';

part 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(FavoritesInitial());

  final favService = FavoriteServices();

  Future<void> getFavorites() async {
    try {
      emit(FavoriteLoading());
      final favorites = await favService.getFavorites();

      emit(FavoriteLoaded(article: favorites));
    } catch (e) {
      emit(FavoriteError(messege: e.toString()));
    }
  }

  Future<bool> isFavorite(String url) async {
    return await favService.isFavorite(url);
  }

  Future<void> toggleFavorites(Article article) async {
    try {
      final isFav = await isFavorite(article.url ?? '');
      if (isFav) {
        await favService.removeFavorites(article.url ?? '');
      } else {
        await favService.addFavorites(article);
      }

      final updated = await favService.getFavorites();
      emit(FavoriteLoaded(article: updated));
    } catch (e) {
      emit(FavoriteError(messege: e.toString()));
    }
  }
}
