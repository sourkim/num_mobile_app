import 'package:flutter/material.dart';
import 'package:num_lesson/screen/state/counter_logic.dart';
import 'package:num_lesson/screen/state/second_screen.dart';
import 'package:num_lesson/screen/state/theme_logic.dart';
import 'package:provider/provider.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    int _counter = 0;
    _counter = context.watch<CounterLogic>().count;
    bool dark = context.watch<ThemeLogic>().dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("First Screen"),
        actions: [
          IconButton(
            onPressed: () {
              context.read<ThemeLogic>().toggleDark();
            },
            icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
            iconSize: 30,
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    context.read<CounterLogic>().decreament();
                  },
                  icon: Icon(Icons.remove_circle, color: Colors.red),
                ),
                Text("${context.watch<CounterLogic>().count}"),
                IconButton(
                  onPressed: () {
                    context.read<CounterLogic>().increament();
                  },
                  icon: Icon(Icons.add_circle, color: Colors.blue),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SecondScreen()),
                );
              },
              child: Text("Next Page"),
            ),
          ],
        ),
      ),
    );
  }
}
