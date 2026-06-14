import 'package:flutter/material.dart';
import 'package:num_lesson/screen/state/counter_logic.dart';
import 'package:provider/provider.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Second Screen")),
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
                  icon: Icon(Icons.remove_circle),
                ),
                Text("${context.watch<CounterLogic>().count}"),
                IconButton(
                  onPressed: () {
                    context.read<CounterLogic>().increament();
                  },
                  icon: Icon(Icons.add_circle),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
