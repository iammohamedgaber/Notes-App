

import 'package:flutter/material.dart';
import 'package:task_manegr/model/note_model.dart';
import 'package:task_manegr/views/widgets/colors_listview.dart';
import 'package:task_manegr/views/widgets/constantns.dart';

class EditNoteColorsList extends StatefulWidget {
  const EditNoteColorsList({super.key, required this.note});
      final NoteModel note;
  @override
  State<EditNoteColorsList> createState() => _EditNoteColorsListState();
}

class _EditNoteColorsListState extends State<EditNoteColorsList> {
  late int currentIndex ;

  @override
  void initState() {
    currentIndex=kcolors.indexOf(Color(widget.note.color));
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38 * 2,
      child: ListView.builder(
        itemCount: kcolors.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              currentIndex = index;
                widget.note.color=kcolors[index].value;
              setState(() {});
            },
            child: Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: ColorItem(
                color: kcolors[index],
                isActive: currentIndex == index,
              ),
            ),
          );
        },
      ),
    );
  }
}
