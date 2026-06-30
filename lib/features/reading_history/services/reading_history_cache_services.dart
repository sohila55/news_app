import 'package:hive_flutter/hive_flutter.dart';
import 'package:news_app/features/reading_history/models/reading_history_model.dart';

abstract class ReadingHistoryCacheService {
  /// save to hive
  Future<void> saveSession(ReadingHistoryModel session);

  /// read from hive
  List<ReadingHistoryModel> getSessions();

  /// delete from hive
  Future<void> deleteSession(String articleId);

  /// clear box
  Future<void> clearBox();
}

class ReadingHistoryCacheServiceImpl extends ReadingHistoryCacheService {
  final String uid;
  ReadingHistoryCacheServiceImpl({required this.uid});

  Box<ReadingHistoryModel> get _box =>
      Hive.box<ReadingHistoryModel>('reading_history_$uid');

  @override
  Future<void> saveSession(ReadingHistoryModel session) async {
    await _box.put(session.articleId, session);
  }

  @override
  List<ReadingHistoryModel> getSessions() {
    print(
      'getSessions called, box open: ${Hive.isBoxOpen('reading_history_$uid')}',
    );
    return _box.values.toList();
  }

  @override
  Future<void> deleteSession(String articleId) async {
    await _box.delete(articleId);
  }

  @override
  Future<void> clearBox() async {
    await _box.clear();
  }
}
