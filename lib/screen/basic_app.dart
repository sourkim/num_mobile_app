import 'package:flutter/material.dart';
import 'package:num_lesson/screen/home_screen.dart';
import 'package:num_lesson/screen/login_screen.dart';
import 'package:num_lesson/screen/main_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: LoginScreen(), debugShowCheckedModeBanner: false);
  }
}
