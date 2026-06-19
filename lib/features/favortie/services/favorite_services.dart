import 'dart:convert';

import 'package:get/get.dart';
import 'package:news_app/core/services/local_storage_db.dart';
import 'package:news_app/core/utils/constants.dart';
import 'package:news_app/features/home/models/news_api_response.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteServices {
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
