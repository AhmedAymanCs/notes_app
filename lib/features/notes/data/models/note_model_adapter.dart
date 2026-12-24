import 'dart:ui';
import 'package:hive_ce/hive.dart';
import 'package:notes/features/notes/data/models/note_model.dart';

/////////////////////////////////////////////////////////////
class NoteModelAdapter extends TypeAdapter<NoteModel> {
  @override
  final int typeId = 1; /////////////
  ///////////////////////////BinaryReader/////////////////////////
  @override
  NoteModel read(BinaryReader reader) => NoteModel(
    id: reader.readString(),
    title: reader.readString(),
    note: reader.readString(),
    cardColor: Color(reader.readInt()),
  );
  /////////////////BinaryWriter///////////////////////
  @override
  void write(BinaryWriter writer, NoteModel obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.title);
    writer.writeString(obj.note);
    writer.writeInt(obj.cardColor.toARGB32());
  }
}
