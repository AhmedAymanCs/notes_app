import 'dart:ui';

class NoteModel {
  final String id;
  final String title;
  final String note;
  final Color cardColor;

  NoteModel({
    required this.title,
    required this.note,
    required this.cardColor,
    required this.id,
  });
}
