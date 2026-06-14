import 'package:flutter/material.dart';
import 'package:num_lesson/asycn_module/controller/darkmode_logic.dart';
import 'package:num_lesson/asycn_module/controller/gridstyle_logic.dart';
import 'package:provider/provider.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool dark = context.watch<DarkmodeLogic>().dark;
    bool isGridStyle = context.watch<GridstyleLogic>().isGridStyle;

    final pic =
        "https://imgcdn.stablediffusionweb.com/2024/4/13/b3bec860-a583-42cd-a352-3f81dbc8fa0c.jpg";
    return Scaffold(
      appBar: AppBar(title: Text("Setting")),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                radius: 100,
                backgroundImage: NetworkImage(pic),
              ),
            ),
          ),
          Divider(),
          Card(
            child: ListTile(
              leading: Icon(Icons.lightbulb),
              title: Text("Swithced to ${dark ? "Dark" : "Light"} Mode "),
              trailing: Icon(dark ? Icons.dark_mode : Icons.light_mode),
              onTap: () {
                context.read<DarkmodeLogic>().toggleDark();
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.style),
              title: Text(
                "Switched to ${isGridStyle ? "Grid" : "List "} Style",
              ),
              trailing: Icon(isGridStyle ? Icons.grid_view : Icons.list),
              onTap: () {
                context.read<GridstyleLogic>().toggleStyle();
              },
            ),
          ),
        ],
      ),
    );
  }
}
