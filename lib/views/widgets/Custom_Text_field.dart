import 'package:flutter/material.dart';
import 'package:task_manegr/views/widgets/constantns.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hint,
    this.maxline = 1,
    this.onSaved,
    this.onChanged
  });
  final String hint;
  final int maxline;
  final void Function(String?)? onSaved;
 final void Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged:onChanged ,
      validator: (value) {
        if (value?.isEmpty??true) {
          return 'Field is required';
        }
        else{return null;}
      },
      onSaved: onSaved,
      maxLines: maxline,
      cursorColor: kprimarycolor,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: kprimarycolor),
        border: buildBorder(),
        enabledBorder:buildBorder(),
        focusedBorder: buildBorder(kprimarycolor),
        errorBorder: buildBorder(Colors.red),
      ),
      

      
    );
  }

  OutlineInputBorder buildBorder([Color]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Color ?? Colors.white),
    );
  }
}
