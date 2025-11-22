import 'package:hive/hive.dart';

class JournalEntry {
  String id;
  String title;
  String pronunciation;
  String example;
  int createdAt;
  String imageUrl;

  JournalEntry({
    required this.id,
    required this.title,
    required this.pronunciation,
    required this.example,
    required this.createdAt,
    required this.imageUrl,
  });
}

class JournalEntryAdapter extends TypeAdapter<JournalEntry> {
  @override
  final int typeId = 1;

  @override
  JournalEntry read(BinaryReader reader) {
    final id = reader.readString();
    final title = reader.readString();
    final pronunciation = reader.readString();
    final example = reader.readString();
    final createdAt = reader.readInt();
    final imageUrl = reader.readString();
    return JournalEntry(
      id: id,
      title: title,
      pronunciation: pronunciation,
      example: example,
      createdAt: createdAt,
      imageUrl: imageUrl,
    );
  }

  @override
  void write(BinaryWriter writer, JournalEntry obj) {
    writer
      ..writeString(obj.id)
      ..writeString(obj.title)
      ..writeString(obj.pronunciation)
      ..writeString(obj.example)
      ..writeInt(obj.createdAt)
      ..writeString(obj.imageUrl);
  }
}
