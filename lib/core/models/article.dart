import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:news_app/core/models/source.dart';

class Article extends HiveObject {
  final Source? source;
  final String? author;
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final DateTime? publishedAt;
  final String? content;

  Article({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  factory Article.fromMap(Map<String, dynamic> map) {
    return Article(
      source: map['source'] != null ? Source.fromMap(map['source']) : null,
      author: map['author'],
      title: map['title'],
      description: map['description'],
      url: map['url'],
      urlToImage: map['urlToImage'],
      publishedAt: map['publishedAt'] != null
          ? DateTime.parse(map['publishedAt'])
          : null,
      content: map['content'],
    );
  }

  String toJson() => json.encode(toMap());

  factory Article.fromJson(String source) =>
      Article.fromMap(json.decode(source));

  Map<String, dynamic> toMap() {
    return {
      if (source != null) 'source': source!.toMap(),
      if (author != null) 'author': author!,
      if (title != null) 'title': title!,
      if (description != null) 'description': description!,
      if (url != null) 'url': url!,
      if (urlToImage != null) 'urlToImage': urlToImage!,
      if (publishedAt != null) 'publishedAt': publishedAt!.toIso8601String(),
      if (content != null) 'content': content!,
    };
  }
}
