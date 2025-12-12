import 'package:flutter/material.dart';
import 'package:task_manegr/views/widgets/constantns.dart';

class CoustomBottom extends StatelessWidget {
  const CoustomBottom({super.key, this.onTap, this.isLoding = false});
  final void Function()? onTap;
  final bool isLoding;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: kprimarycolor,
          borderRadius: BorderRadius.circular(16),
        ),
        height: 55,

        width: MediaQuery.of(context).size.width,
        child: Center(
          child: isLoding
              ? SizedBox(
                height: 28,
                width: 28,
                child: const CircularProgressIndicator(color: Colors.black))
              : const Text(
                  'Add',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      ),
    );
  }
}
