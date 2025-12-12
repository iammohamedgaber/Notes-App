import 'package:bloc/bloc.dart';
import 'package:hive/hive.dart';
import 'package:meta/meta.dart';
import 'package:task_manegr/model/note_model.dart';
import 'package:task_manegr/views/widgets/constantns.dart';

part 'notescubit_state.dart';

class NotesCubit extends Cubit<NotescubitState> {
  NotesCubit() : super(NotescubitInitial());
      List<NoteModel>? notes;
  fetchAllNotes() async {
    
      var notesBox = Hive.box<NoteModel>(kNotesBox);

       notes = notesBox.values.toList();
     
        emit(NotesSuccs());
     
    
  }
}
