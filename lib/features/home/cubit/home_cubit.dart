import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/article.dart';
import 'package:news_app/core/services/local_storage_db.dart';
import 'package:news_app/core/utils/constants.dart';
import 'package:news_app/features/home/models/news_api_response.dart';
import 'package:news_app/features/home/models/top_headlines_body.dart';
import 'package:news_app/features/home/services/home_services.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final HomeServices _homeServices = HomeServices();
  final SharedPrefs sharedPrefs = SharedPrefs();

  Future<void> getTopHeadLinesData() async {
    emit(TopHeadLineNewsLoading());
    try {
      final topHeadlinesResponse = TopHeadlinesBody(
        category: 'technology',
        country: 'us',
        pageSize: 10,
        page: 1,
      );

      final result = await _homeServices.getTopHeeadLines(topHeadlinesResponse);
      emit(TopHeadLineNewsLoaded(result.articles));
    } catch (e) {
      emit(TopHeadLineNewsError(errorMessage: e.toString()));
    }
  }

  Future<void> recommendationNewsData() async {
    emit(RecommendedNewsLoading());
    try {
      final body = TopHeadlinesBody(pageSize: 20, page: 1);
      final result = await _homeServices.getTopHeeadLines(body);

      emit(RecommendedNewsLoaded(result.articles));
    } catch (e) {
      emit(RecommendedNewsError(e.toString()));
    }
  }

  ///// favorite
  // Future<void> setFavorite(Article article) async {
  //   emit(FavoriteLoading());
  //   try {
  //     final favorites = await sharedPrefs.getListString(AppConstants.apiKey);
  //     final List<Article> favArticle = [];
  //     if (favorites != null) {
  //       for (var item in favorites) {
  //         final favItem = Article.fromJson(item);
  //         favArticle.add(favItem);
  //       }
  //     }
  //     final isFound = favArticle.any(
  //       (favItem) => favItem.title == article.title,
  //     );
  //     if (isFound) {
  //       final index = favArticle.indexWhere(
  //         (favItem) => favItem.title == article.title,
  //       );
  //       favArticle.remove(favArticle[index]);
  //       await sharedPrefs.setListString(
  //         AppConstants.apiKey,
  //         favArticle.map((e) => e.toJson()).toList(),
  //       );
  //       emit(FavoriteRemoved());

  //     }
  //   } catch (e) {}
  // }
}
