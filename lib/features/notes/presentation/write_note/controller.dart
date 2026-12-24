import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:notes/core/utils/color_manager.dart';
import 'package:notes/core/utils/styles_manager.dart';
import 'package:notes/features/notes/logic/notes_cubit.dart';

class WriteNoteController {
  final titleController = TextEditingController();
  final noteController = TextEditingController();
  final noteColor = ValueNotifier<Color>(ColorManager.primaryDarkColor);

  void pickColor(BuildContext context) {
    Color tempColor = noteColor.value;

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: ColorManager.primaryColor,
        title: Text('Pick a color', style: StyleManager.title),
        content: SingleChildScrollView(
          child: ColorPicker(
            pickerColor: noteColor.value,
            onColorChanged: (color) => tempColor = color,
            enableAlpha: false,
            labelTypes: const [],
            pickerAreaHeightPercent: 0.8,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
          TextButton(
            onPressed: () {
              noteColor.value = tempColor;
              Navigator.pop(dialogContext);
            },
            child: const Text(
              'Done',
              style: TextStyle(color: Colors.lightGreen),
            ),
          ),
        ],
      ),
    );
  }

  void navPop(BuildContext context) {
    context.read<NotesCubit>().resetStatus();
    Navigator.pop(context);
  }

  void saveNote(BuildContext context) {
    if (titleController.text.trim().isEmpty &&
        noteController.text.trim().isEmpty) {
      return;
    }

    context.read<NotesCubit>().addNote(
      title: titleController.text,
      note: noteController.text,
      color: noteColor.value,
    );
    Navigator.pop(context);
  }

  void dispose() {
    titleController.dispose();
    noteController.dispose();
    noteColor.dispose();
  }
}

//bloc selector
