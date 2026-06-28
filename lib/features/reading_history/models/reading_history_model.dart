import 'package:hive_flutter/adapters.dart';

class ReadingHistoryModel extends HiveObject {
  final String userId;
  final String articleId;
  final String title;
  final String image;
  final DateTime openedAt;
  final int readingMinutes;

  ReadingHistoryModel({
    required this.userId,
    required this.articleId,
    required this.title,
    required this.image,
    required this.openedAt,
    required this.readingMinutes,
  });

  factory ReadingHistoryModel.fromMap(Map<String, dynamic> map) {
    return ReadingHistoryModel(
      userId: map['userId'],
      articleId: map['articleId'],
      title: map['title'] ?? '',
      image: map['image'] ?? '',
      openedAt: map['openedAt'] ?? DateTime.now(),
      readingMinutes: map['readingMinutes'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'articleId': articleId,
      'title': title,
      'image': image,
      'openedAt': openedAt,
      'readingMinutes': readingMinutes,
    };
  }
}
