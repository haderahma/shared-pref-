import 'package:flutter/material.dart';

class TextFeildWidget extends StatelessWidget {
  const TextFeildWidget({super.key, required this.controller, required this.text, required this.mess});
final TextEditingController controller;
final String text;
final String mess;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
         if (value == null || value.isEmpty) {
      return mess;
      };
      return null;
      },
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15)),
        hint: Text(text,style:const TextStyle(color: Colors.grey),),
      ),
    );
  }
} 