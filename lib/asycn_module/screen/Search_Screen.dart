import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:num_lesson/asycn_module/controller/darkmode_logic.dart';
import 'package:num_lesson/asycn_module/controller/gridstyle_logic.dart';
import 'package:num_lesson/asycn_module/screen/product_detail.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../model/product_model.dart';
import '../service/product_service.dart';

class SearchScreenState extends StatefulWidget {
  const SearchScreenState({super.key});

  @override
  State<SearchScreenState> createState() => _SearchScreenStateState();
}

class _SearchScreenStateState extends State<SearchScreenState> {
  final _scroller = ScrollController();

  bool _showIcon = false;
  bool _isGridStyle = true;
  bool _dark = false;
  @override
  void initState() {
    super.initState();
    _scroller.addListener(() {
      if (_scroller.position.pixels > 500) {
        setState(() {
          _showIcon = true;
        });
      } else {
        setState(() {
          _showIcon = false;
        });
      }
    });
  }

  final _searchCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    _dark = context.watch<DarkmodeLogic>().dark;
    _isGridStyle = context.watch<GridstyleLogic>().isGridStyle;
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchCtrl,
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: "Search",
          ),
          onSubmitted: (text) {
            setState(() {
               _futureData = _service.search(_searchCtrl.text.trim());
            });
          },
        ),
      ),
      body: _buildBody(),
      floatingActionButton: _showIcon ? _buildFloating() : null,
    );
  }

  Widget _buildFloating() {
    return FloatingActionButton(
      onPressed: () {
        _scroller.animateTo(
          0.0,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      },
      child: Icon(Icons.arrow_upward),
    );
  }
  // Future<String> _leaodingApi() {
  //   return Future.delayed(Duration(seconds: 2), () {
  //     return "Some Data";
  //   });
  // }

  final _service = ProductService();

  late Future<List<ProductModel>> _futureData = _service.search(_searchCtrl.text.trim());

  Widget _buildBody() {
    return Center(
      child: RefreshIndicator(
        onRefresh: () async {
          setState(() {
             _futureData = _service.search(_searchCtrl.text.trim());
          });
        },
        child: FutureBuilder<List<ProductModel>>(
          future: _futureData,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return _buildError(snapshot.error.toString());
            } else if (snapshot.connectionState == ConnectionState.done) {
              return _buildGridView(snapshot.data);
            } else {
              return _buildLoading();
            }
          },
        ),
      ),
    );
  }

  Widget _buildGridView(List<ProductModel>? items) {
    if (items == null) {
      return Center();
    }

    bool _isLandScape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    double screenWidth = MediaQuery.of(context).size.width;
    return GridView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 1200 ? ((screenWidth - 1200) / 2) : 8,
      ),
      // controller of scrooll
      controller: _scroller,
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _isGridStyle ? (_isLandScape ? 4 : 2) : 1,
        childAspectRatio: _isGridStyle ? 2 / 3 : 5 / 4,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductDeatailScreen(item),
              ),
            );
          },
          child: Card(
            child: Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(8),
                    child: CachedNetworkImage(
                      fit: BoxFit.cover,
                      width: double.maxFinite,
                      // wehn img is issus
                      placeholder: (_, _) => Container(color: Colors.grey),
                      errorWidget: (_, _, _) =>
                          Container(color: Colors.grey.shade800),
                      // imageUrl: item["images"][0],
                      imageUrl: item.images[0],
                    ),
                  ),
                ),
                // title
                Padding(
                  padding: EdgeInsetsGeometry.all(8),
                  child: Text(
                    // item['title'],
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.all(8),
                  child: Text(
                    // 'USD ${item['price']}',
                    'USD ${item.price}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.purple[400]),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLoading() {
    bool isLandScape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    double screenWidth = MediaQuery.of(context).size.width;
    return Skeletonizer(
      child: GridView.builder(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth > 1200 ? ((screenWidth - 1200) / 2) : 8,
        ),
        controller: _scroller,
        physics: BouncingScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: _isGridStyle ? (isLandScape ? 4 : 2) : 1,
          childAspectRatio: _isGridStyle ? 2 / 3 : 5 / 4,
        ),
        itemCount: 20,
        itemBuilder: (context, index) {
          return Card(
            child: Column(
              children: [
                Expanded(child: Container(color: Colors.grey.shade200)),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "title title",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "USA: Price",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildError(String error) {
    return Column(
      children: [
        Text("Error: $error"),
        FilledButton(
          onPressed: () {
            setState(() {
              _futureData = _service.search(_searchCtrl.text.trim());
            });
          },

          child: Text("Retry"),
        ),
      ],
    );
  }
}
