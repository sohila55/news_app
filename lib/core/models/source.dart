import 'package:hive/hive.dart';

class Source extends HiveObject {
  final String? id;
  final String? name;

  Source({this.id, required this.name});

  factory Source.fromMap(Map<String, dynamic> map) {
    return Source(id: map['id'], name: map['name'] ?? '');
  }

  Map<String, dynamic> toMap() {
    return {if (id != null) 'id': id!, 'name': name};
  }
}
