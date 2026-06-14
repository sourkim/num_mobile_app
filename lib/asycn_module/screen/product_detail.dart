import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:num_lesson/asycn_module/model/product_model.dart';
import 'package:num_lesson/asycn_module/url_util.dart';

class ProductDeatailScreen extends StatefulWidget {
  ProductModel item;
  ProductDeatailScreen(this.item);

  @override
  State<ProductDeatailScreen> createState() => _ProductDeatailScreenState();
}

class _ProductDeatailScreenState extends State<ProductDeatailScreen> {
  final _urlUtil = UrlUtil();
  @override
  Widget build(BuildContext context) {
    final item = this.widget.item;
    return Scaffold(
      appBar: AppBar(title: Text("Product Detail Screen")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            _buildSlidShow(),
            Row(
              children: [
                Expanded(
                  child: Card(
                    child: ListTile(
                      leading: Icon(Icons.shopping_cart),
                      title: Text(item.title),
                    ),
                  ),
                ),
                Card(
                  child: IconButton(
                    onPressed: () {
                      String number = "+855 010829656";
                      _urlUtil.open("tel:$number");
                    },
                    icon: Icon(Icons.call),
                  ),
                ),
              ],
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(item.description),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.category),
                title: Text(item.category.name),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Card(
                    child: ListTile(
                      leading: FaIcon(FontAwesomeIcons.dollarSign),
                      title: Text(item.price.toStringAsFixed(2)),
                    ),
                  ),
                ),
                Card(
                  child: IconButton(
                    onPressed: () {
                      String map =
                          "https://www.google.com/maps/place/National+Olympic+Stadium/@11.5612541,104.918594,14.75z/data=!4m6!3m5!1s0x310951165ff4e519:0xe27c9eb725bf4eb!8m2!3d11.558333!4d104.9121024!16zL20vMDZmNzZt?entry=ttu&g_ep=EgoyMDI2MDUyMC4wIKXMDSoASAFQAw%3D%3D";
                      _urlUtil.open(map);
                    },
                    icon: Icon(Icons.map),
                  ),
                ),
              ],
            ),
            FilledButton(onPressed: () {}, child: Text("Add To Card")),
          ],
        ),
      ),
    );
  }

  Widget _buildSlidShow() {
    final images = this.widget.item.images;
    return CarouselSlider.builder(
      itemCount: images.length,
      itemBuilder: (context, index, realIndex) {
        final pic = images[index];
        return ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(8),
          child: CachedNetworkImage(
            imageUrl: pic,
            placeholder: (_, _) => Container(color: Colors.grey),
            errorWidget: (_, _, _) => Container(color: Colors.grey.shade800),
            fit: BoxFit.cover,
            width: double.maxFinite,
          ),
        );
      },
      options: CarouselOptions(enlargeCenterPage: true, aspectRatio: 1 / 1),
    );
  }
}
