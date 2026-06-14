import 'package:flutter/material.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  Widget build(BuildContext context) {
    final profile =
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRVA_HrQLjkHiJ2Ag5RGuwbFeDKRLfldnDasw&s";
    return Scaffold(
      appBar: AppBar(title: Text('Menu Screen'), backgroundColor: Colors.amber),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              ClipOval(
                child: Image.network(
                  profile,
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.dark_mode),
                  title: Text("Change Theme"),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.language),
                  title: Text("Change language"),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.phone_android),
                  title: Text("Developer"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
