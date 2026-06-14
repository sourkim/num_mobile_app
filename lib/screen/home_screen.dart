import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:num_lesson/screen/detail_screen.dart';
import 'package:num_lesson/screen/food_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    // return _buildSlidshow();
    return ListView(
      children: [
        _buildSlidshow(),
        _buildGridView(),
        _buildSlidshow(),
        _buildGridView(),
      ],
    );
  }

  Widget _buildSlidshow() {
    return CarouselSlider.builder(
      options: CarouselOptions(
        aspectRatio: 5 / 3,
        viewportFraction: 0.9,
        autoPlay: true,
      ),
      itemCount: foodList1.length,
      itemBuilder: (context, index, viewIndex) {
        Food item = foodList1[index];

        return InkWell(
          onTap: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => DetailScreen(item)));
          },
          child: Card(
            child: Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      item.image,
                      fit: BoxFit.cover,
                      width: double.maxFinite,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    item.title,
                    style: GoogleFonts.freehand(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildListView() {
    return SizedBox(
      height: 300,
      child: PageView.builder(
        scrollDirection: Axis.horizontal,
        physics: BouncingScrollPhysics(),
        itemCount: foodList1.length,
        itemBuilder: (context, index) {
          Food item = foodList1[index];
          return Card(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                item.image,
                fit: BoxFit.cover,
                // width: double.maxFinite,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGridView() {
    return GridView.builder(
      physics: BouncingScrollPhysics(),
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      itemCount: westernFoods.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2 / 3, // x/y
      ),
      itemBuilder: (context, index) {
        Food item = westernFoods[index];
        return Card(
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    item.image,
                    fit: BoxFit.cover,
                    width: double.maxFinite,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(item.title),
              ),
            ],
          ),
        );
      },
    );
  }
}
