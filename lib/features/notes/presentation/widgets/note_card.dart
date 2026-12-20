import 'package:flutter/material.dart';
import 'package:notes/core/utils/color_manager.dart';
import 'package:notes/features/notes/data/models/note_model.dart';

class NoteCard extends StatelessWidget {
  final NoteModel note;
  const NoteCard({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: note.cardColor),
      child: Column(
        children: [
          Text(note.title, style: TextStyle(color: ColorManager.white)),
          Text(note.note, style: TextStyle(color: ColorManager.white)),
        ],
      ),
    );
  }
}
