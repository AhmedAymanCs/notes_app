import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/core/utils/color_manager.dart';
import 'package:notes/core/utils/styles_manager.dart';
import 'package:notes/features/notes/logic/notes_cubit.dart';
import 'package:notes/features/notes/presentation/write_note/controller.dart';

class WriteNoteBlocProvider extends StatelessWidget {
  const WriteNoteBlocProvider({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = ModalRoute.of(context)!.settings.arguments as NotesCubit;
    return BlocProvider.value(value: cubit, child: const WriteNote());
  }
}

class WriteNote extends StatefulWidget {
  const WriteNote({super.key});

  @override
  State<WriteNote> createState() => _WriteNoteState();
}

class _WriteNoteState extends State<WriteNote> {
  late WriteNoteController controller;

  @override
  void initState() {
    super.initState();
    controller = WriteNoteController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () => controller.navPop(context),
          icon: const Icon(Icons.arrow_back_ios, color: ColorManager.white),
        ),
        actions: [
          ValueListenableBuilder<Color>(
            valueListenable: controller.noteColor,
            builder: (context, color, child) => GestureDetector(
              onTap: () => controller.pickColor(context),
              child: Container(
                height: 20,
                width: 20,
                decoration: BoxDecoration(shape: BoxShape.circle, color: color),
              ),
            ),
          ),
          IconButton(
            onPressed: () => controller.pickColor(context),
            icon: const Icon(Icons.colorize, color: ColorManager.white),
          ),
          IconButton(
            onPressed: () => controller.saveNote(context),
            icon: const Icon(Icons.check, color: ColorManager.white),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              TextField(
                controller: controller.titleController,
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
                  controller: controller.noteController,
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
