import 'package:flutter/material.dart';
import 'package:news_app/core/models/article.dart';

import 'package:news_app/core/view/widgets/article_widget.dart';
import 'package:news_app/features/home/models/news_api_response.dart';

class RecommendedNews extends StatelessWidget {
  const RecommendedNews({super.key, required this.articles});
  final List<Article> articles;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: articles.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => SizedBox(height: 16.0),
      itemBuilder: (context, index) {
        final article = articles[index];

        return ArticleWidget(article: article);
      },
    );
  }
}
