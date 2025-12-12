import 'package:flutter/material.dart';
import 'package:task_manegr/model/note_model.dart';
import 'package:task_manegr/views/widgets/editnoteviewbody.dart';

class EditNoteView extends StatelessWidget {
  const EditNoteView({super.key, required this.note});
  final NoteModel note;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:EditNoteViewBody(note: note,),
    );
  }
}