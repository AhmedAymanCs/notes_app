import 'package:flutter/material.dart';
import 'package:notes/core/utils/color_manager.dart';
import 'package:notes/core/utils/styles_manager.dart';

class WriteNote extends StatefulWidget {
  const WriteNote({super.key});

  @override
  State<WriteNote> createState() => _WriteNoteState();
}

class _WriteNoteState extends State<WriteNote> {
  late TextEditingController titleController;
  late TextEditingController noteController;
  late Color noteColor;
  @override
  void initState() {
    super.initState();
    titleController = TextEditingController();
    noteController = TextEditingController();
    noteColor = ColorManager.primaryColor;
  }

  @override
  void dispose() {
    titleController.dispose();
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, color: ColorManager.white),
        ),
        actions: [
          Container(
            height: 20,
            width: 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: noteColor,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.colorize, color: ColorManager.white),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              TextField(
                controller: titleController,
                textInputAction: TextInputAction.next,
                cursorColor: ColorManager.white,
                style: StyleManager.title,
                decoration: const InputDecoration(
                  hintText: 'Title',
                  hintStyle: StyleManager.titleHint,
                  border: InputBorder.none,
                ),
              ),
              Expanded(
                child: TextField(
                  controller: noteController,
                  maxLines: null,
                  expands: true,
                  textAlignVertical: TextAlignVertical.top,
                  keyboardType: TextInputType.multiline,
                  cursorColor: ColorManager.white,
                  style: StyleManager.body,
                  decoration: const InputDecoration(
                    hintText: 'Type something...',
                    hintStyle: StyleManager.bodyHint,
                    border: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
