import 'package:flutter/material.dart';
import 'package:num_lesson/asycn_module/controller/darkmode_logic.dart';
import 'package:num_lesson/asycn_module/screen/parent_screen.dart';
import 'package:num_lesson/asycn_module/screen/product_screen.dart';
import 'package:provider/provider.dart';

class ApiApp extends StatelessWidget {
  const ApiApp({super.key});

  @override
  Widget build(BuildContext context) {
    bool dark = context.watch<DarkmodeLogic>().dark;
    return MaterialApp(
      home: ParentScreen(),
      debugShowCheckedModeBanner: false,
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
      ),
    );
  }
}
