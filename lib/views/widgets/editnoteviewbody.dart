import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manegr/cubits/notes_cubit/notescubit_cubit.dart';
import 'package:task_manegr/model/note_model.dart';
import 'package:task_manegr/views/widgets/Custom_AppBar.dart';
import 'package:task_manegr/views/widgets/Custom_Text_field.dart';
import 'package:task_manegr/views/widgets/Edit_NoteColors_List.dart';

class EditNoteViewBody extends StatefulWidget {
  const EditNoteViewBody({super.key, required this.note});
  final NoteModel note;

  @override
  State<EditNoteViewBody> createState() => _EditNoteViewBodyState();
}

class _EditNoteViewBodyState extends State<EditNoteViewBody> {
  String? titel, subTitel;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 50),
          CustomAppBar(
            title: 'Edit Note',
            icon: Icons.check,
            onPressed: () {
              widget.note.titel = titel ?? widget.note.titel;
              widget.note.subTitel = subTitel ?? widget.note.subTitel;
              widget.note.save();
              BlocProvider.of<NotesCubit>(context).fetchAllNotes();
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 50),
          CustomTextField(
            hint: widget.note.titel,
            onChanged: (value) {
              titel = value;
            },
          ),
          const SizedBox(height: 28),
          CustomTextField(
            hint: widget.note.subTitel,
            maxline: 6,
            onChanged: (value) {
              subTitel = value;
            },
          ),
          const SizedBox(height: 35),
          EditNoteColorsList(note: widget.note),
        ],
      ),
    );
  }
}
