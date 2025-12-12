import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:task_manegr/cubits/Add_note_cubit/add_note_cubit.dart';
import 'package:task_manegr/model/note_model.dart';
import 'package:task_manegr/views/widgets/Coustom_Bottom.dart';
import 'package:task_manegr/views/widgets/Custom_Text_field.dart';
import 'package:flutter/material.dart';
import 'package:task_manegr/views/widgets/colors_listview.dart';

class AddNoteForm extends StatefulWidget {
  const AddNoteForm({super.key});

  @override
  State<AddNoteForm> createState() => _AddNoteFormState();
}

class _AddNoteFormState extends State<AddNoteForm> {
  final GlobalKey<FormState> formkey = GlobalKey();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  String? titel, subTitel;
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formkey,
      child: ListView(
        shrinkWrap: true,
        children: [
          const SizedBox(height: 32),
          CustomTextField(
            hint: 'Titel',
            onSaved: (value) {
              titel = value;
            },
          ),
          const SizedBox(height: 16),
          CustomTextField(
            hint: 'Content',
            maxline: 6,
            onSaved: (value) {
              subTitel = value;
            },
          ),
          const SizedBox(height: 22),

        const  ColorsListview(),
          const SizedBox(height: 22),

          BlocBuilder<AddNoteCubit, AddNoteState>(
            builder: (context, state) {
              return CoustomBottom(
                isLoding: state is AddNoteLoading ? true : false,
                onTap: () {
                  if (formkey.currentState!.validate()) {
                    var currentDate = DateTime.now();
                    var formatedcurrentDate = DateFormat(
                      'yyyy-MM-dd',
                    ).format(currentDate);
                    formkey.currentState!.save();
                    var noteModel = NoteModel(
                      titel: titel!,
                      subTitel: subTitel!,
                      date: formatedcurrentDate,
                      color: Colors.blue.alpha,
                    );
                    BlocProvider.of<AddNoteCubit>(context).addNote(noteModel);
                    setState(() {
                      formkey.currentState!.reset();
                    });
                  } else {
                    autovalidateMode = AutovalidateMode.always;
                    setState(() {});
                  }
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

