import 'package:flutter/material.dart';
import 'package:num_lesson/screen/state/counter_logic.dart';
import 'package:num_lesson/screen/state/state_app.dart';
import 'package:num_lesson/screen/state/theme_logic.dart';
import 'package:provider/provider.dart';

Widget StateProvider() {
  return MultiProvider(
    providers: [ChangeNotifierProvider(create: (context) => CounterLogic()),
    ChangeNotifierProvider(create: (context) => ThemeLogic(),)
    ],
    child: StateApp(),
  );
}
