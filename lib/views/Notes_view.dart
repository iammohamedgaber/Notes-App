import 'package:flutter/material.dart';
import 'package:task_manegr/views/widgets/Add_Note_BottomSheet.dart';
import 'package:task_manegr/views/widgets/Notes_View_Body.dart';

class NotesView extends StatelessWidget {
  const NotesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueGrey,
        
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
    
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
    
            context: context,
            builder: (context) {
              return AddNoteBottomSheet();
            },
          );
        },
        child: const Icon(Icons.add),
      ),
      body:  NotesViewBody(),
    );
  }
}
