import 'package:hive_flutter/hive_flutter.dart';
import 'package:news_app/core/models/article.dart';

class ArticleAdapter extends TypeAdapter<Article> {
  @override
  Article read(BinaryReader reader) {
    return Article(
      source: reader.read(),
      author: reader.read(),
      title: reader.read(),
      description: reader.read(),
      url: reader.read(),
      urlToImage: reader.read(),
      publishedAt: reader.read(),
      content: reader.read(),
    );
  }

  @override
  int get typeId => 0;

  @override
  void write(BinaryWriter writer, Article obj) {
    writer.write(obj.source);
    writer.write(obj.author);
    writer.write(obj.title);
    writer.write(obj.description);
    writer.write(obj.url);
    writer.write(obj.urlToImage);
    writer.write(obj.publishedAt);
    writer.write(obj.content);
  }
}
