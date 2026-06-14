import 'package:flutter/material.dart';

class CounterLogic extends ChangeNotifier {
  int _counter = 0;
  int get count => _counter;

  void decreament() {
    _counter--;
    notifyListeners();
  }

  void increament() {
    _counter++;
    notifyListeners();
  }
}
