import 'package:flutter/material.dart';

class WriteNote extends StatefulWidget {
  const WriteNote({super.key});

  @override
  State<WriteNote> createState() => _WriteNoteState();
}

class _WriteNoteState extends State<WriteNote> {
  late TextEditingController titleController;
  late TextEditingController noteController;
  @override
  void initState() {
    super.initState();
    titleController = TextEditingController();
    noteController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(children: [TextField(controller: titleController)]),
      ),
    );
  }
}
