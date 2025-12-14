import 'package:flutter/material.dart';
import 'package:shared_pref_app/feature/home/presentation/screen/home_screen.dart';

class SharedPrefApp extends StatelessWidget {
  const SharedPrefApp({super.key});


  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen()
    );
  }
}
