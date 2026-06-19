import 'dart:convert';

import 'package:hive/hive.dart';
import 'package:news_app/core/models/article.dart';
import 'package:news_app/core/services/local_storage_db.dart';
import 'package:news_app/core/utils/constants.dart';

/*
class FavoriteSharedPreferenceServices {
  //////////// add favorite ////////////////////////
  final prefs = SharedPrefs();

  Future<void> addFavorites(Article article) async {
    final raw = await prefs.getListString(AppConstants.favoriteKey);
    final jsonList = List<String>.from(raw ?? []);
    jsonList.add(jsonEncode(article.toJson()));
    await prefs.setListString(AppConstants.favoriteKey, jsonList);
  }

  //////////// remove favorite ////////////////////
  Future<void> removeFavorites(String url) async {
    final raw = await prefs.getListString(AppConstants.favoriteKey);

    final jsonList = List<String>.from(raw ?? []);
    jsonList.removeWhere((element) {
      final article = Article.fromJson(jsonDecode(element));
      return article.url == url;
    });

    await prefs.setListString(AppConstants.favoriteKey, jsonList);
  }

  ///////////// load favorite //////////////////////

  Future<List<Article>> getFavorites() async {
    final raw = await prefs.getListString(AppConstants.favoriteKey);
    final jsonList = List<String>.from(raw ?? []);

    return jsonList.map((item) => Article.fromJson(jsonDecode(item))).toList();
  }

  ////////////// is favorite ////////////////////

  Future<bool> isFavorite(String url) async {
    final favorites = await getFavorites();
    return favorites.any((element) => element.url == url);
  }
}


*/

class FavoriteHiveServices {
  ////////////////////// add Favorite /////////////////////////////

  // get the already-opened box
  Box<Article> get _box => Hive.box<Article>('favorites');

  //////////// add favorites /*/////////////////////
  Future<void> addFavorites(Article article) async {
    // url as key
    await _box.put(article.url, article);
  }

  //////////// remove favorites ////////////////////
  Future<void> removeFavorites(String url) async {
    await _box.delete(url);
  }

  //////////// isFavorite ///////////////////////
  bool isFavorite(String url) {
    return _box.containsKey(url);
  }

  ///////////// load Favorite //////////////////////
  List<Article> loadFavorites() {
    return _box.values.toList();
  }
}
