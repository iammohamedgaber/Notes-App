import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:task_manegr/cubits/notes_cubit/notescubit_cubit.dart';
import 'package:task_manegr/model/note_model.dart';
import 'package:task_manegr/simple_bloc_observer.dart';
import 'package:task_manegr/views/Notes_view.dart';
import 'package:task_manegr/views/widgets/constantns.dart';

void main() async {
  await Hive.initFlutter();

  Bloc.observer = SimpleBlocObservere();

  Hive.registerAdapter(NoteModelAdapter());
  await Hive.openBox<NoteModel>(kNotesBox);

  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotesCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(fontFamily: 'Poppins', brightness: Brightness.dark),
        home: NotesView(),
      ),
    );
  }
}
