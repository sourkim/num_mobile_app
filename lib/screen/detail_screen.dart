import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:num_lesson/screen/food_list.dart';

class DetailScreen extends StatelessWidget {
  Food item;
  DetailScreen(this.item);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Screen")),
      body: ListView(
        children: [
          Card(
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(15),
              child: Image.network(
                "${item.image}",
                fit: BoxFit.cover,
                width: double.maxFinite,
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: FaIcon(FontAwesomeIcons.bowlFood),
              title: Text("${item.title}", style: GoogleFonts.freehand()),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.currency_exchange),
              title: Text("\$${item.price}"),
            ),
          ),
        ],
      ),
    );
  }
}
