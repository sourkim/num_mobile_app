import 'package:flutter/material.dart';
import 'package:num_lesson/asycn_module/api_app.dart';
import 'package:num_lesson/asycn_module/controller/darkmode_logic.dart';
import 'package:num_lesson/asycn_module/controller/gridstyle_logic.dart';
import 'package:provider/provider.dart';

Widget apiProvider() {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => DarkmodeLogic()),
      ChangeNotifierProvider(create: (context) => GridstyleLogic()),
    ],
    child: ApiApp(),
  );
}
