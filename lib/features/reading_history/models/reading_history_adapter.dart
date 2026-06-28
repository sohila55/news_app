import 'package:hive_flutter/hive_flutter.dart';
import 'package:news_app/features/reading_history/models/reading_history_model.dart';

class ReadingHistoryAdapter extends TypeAdapter<ReadingHistoryModel> {
  @override
  ReadingHistoryModel read(BinaryReader reader) {
    return ReadingHistoryModel(
      userId: reader.read(),
      articleId: reader.read(),
      title: reader.read(),
      image: reader.read(),
      openedAt: reader.read(),
      readingMinutes: reader.read(),
    );
  }

  @override
  int get typeId => 2;

  @override
  void write(BinaryWriter writer, ReadingHistoryModel obj) {
    writer.write(obj.userId);
    writer.write(obj.articleId);
    writer.write(obj.title);
    writer.write(obj.image);
    writer.write(obj.openedAt);
    writer.write(obj.readingMinutes);
  }
}
