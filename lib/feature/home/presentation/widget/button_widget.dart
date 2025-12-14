import 'package:flutter/material.dart';

class ElevatedButtonWidget extends StatelessWidget {
  const ElevatedButtonWidget({super.key, required this.text, required this.onPressed});
  final String text;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        fixedSize: const Size(double.maxFinite, 50),
        shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(12))
        ),
      onPressed: () {
         onPressed(); },
      child: Text(text,style: const TextStyle(color: Colors.white),),);
  }
}