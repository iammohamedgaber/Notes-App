 import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manegr/cubits/notes_cubit/notescubit_cubit.dart';
import 'package:task_manegr/views/widgets/Custom_AppBar.dart';

import 'package:task_manegr/views/widgets/Notes_Listview.dart';

class NotesViewBody extends StatefulWidget {
  const NotesViewBody({super.key});

  @override
  State<NotesViewBody> createState() => _NotesViewBodyState();
}

class _NotesViewBodyState extends State<NotesViewBody> {
   void initState() {
    BlocProvider.of<NotesCubit>(context).fetchAllNotes();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          SizedBox(height: 50),
          CustomAppBar(title: 'Notes',icon: Icons.search,),
          SizedBox(height: 20),
          Expanded(child: NotesListview()),
        ],
      ),
    );
  }
}
