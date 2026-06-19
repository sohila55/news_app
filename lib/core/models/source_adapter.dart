import 'package:hive_flutter/hive_flutter.dart';
import 'package:news_app/core/models/source.dart';

class SourceAdapter extends TypeAdapter<Source> {
  @override
  Source read(BinaryReader reader) {
    return Source(id: reader.read(), name: reader.read());
  }

  @override
  int get typeId => 1;

  @override
  void write(BinaryWriter writer, Source obj) {
    writer.write(obj.id);
    writer.write(obj.name);
  }
}
