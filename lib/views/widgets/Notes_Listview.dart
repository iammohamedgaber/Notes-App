import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manegr/cubits/notes_cubit/notescubit_cubit.dart';
import 'package:task_manegr/model/note_model.dart';
import 'package:task_manegr/views/widgets/Custom_NoteItem.dart';

class NotesListview extends StatefulWidget {
  const NotesListview({super.key});

  @override
  State<NotesListview> createState() => _NotesListviewState();
}

class _NotesListviewState extends State<NotesListview> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotesCubit, NotescubitState>(
      builder: (context, state) {
     final   List<NoteModel> notes =
            BlocProvider.of<NotesCubit>(context).notes!;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: ListView.builder(
            padding: EdgeInsets.all(0),
            itemCount: notes.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: NoteItem(note: notes[index]),
              );
            },
          ),
        );
      },
    );
  }
}
