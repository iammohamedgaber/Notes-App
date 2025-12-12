import 'package:flutter/material.dart';

class CustomSearchIcon extends StatelessWidget {
  const CustomSearchIcon({super.key, required this.icon, this.onPressed});
  final IconData icon;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.grey.withAlpha(40),
      ),
      height: 46,
      width: 46,
      child: Center(
        child: IconButton(
          onPressed: onPressed,
          icon: Icon(icon),
          iconSize: 28,
        ),
      ),
    );
  }
}
