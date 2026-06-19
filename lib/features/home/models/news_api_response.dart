import 'package:news_app/core/models/article.dart';

class NewsApiResponse {
  final String status;
  final int totalResults;
  final List<Article>? articles;

  NewsApiResponse({
    required this.status,
    required this.totalResults,
    this.articles,
  });

  factory NewsApiResponse.fromMap(Map<String, dynamic> map) {
    return NewsApiResponse(
      status: map['status'] ?? '',
      totalResults: map['totalResults']?.toInt() ?? 0,
      articles: map['articles'] != null
          ? List<Article>.from(
              (map['articles'] as List).map((x) => Article.fromMap(x)),
            )
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'status': status,
      'totalResults': totalResults,
      if (articles != null)
        'articles': List<dynamic>.from(articles!.map((x) => x.toMap())),
    };
  }
}
