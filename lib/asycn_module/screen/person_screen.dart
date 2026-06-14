import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:num_lesson/asycn_module/controller/darkmode_logic.dart';
import 'package:num_lesson/asycn_module/model/the_person_model.dart';
import 'package:num_lesson/asycn_module/screen/movie_detail.dart';
import 'package:num_lesson/asycn_module/screen/person_detail.dart';
import 'package:num_lesson/asycn_module/service/person_service.dart';
import '../controller/gridstyle_logic.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PersonScreen extends StatefulWidget {
  const PersonScreen({super.key});

  @override
  State<PersonScreen> createState() => _PersonScreenState();
}

class _PersonScreenState extends State<PersonScreen> {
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

  @override
  Widget build(BuildContext context) {

    _dark = context.watch<DarkmodeLogic>().dark;
    _isGridStyle = context.watch<GridstyleLogic>().isGridStyle;

    return Scaffold(
      appBar: AppBar(
        title: Text("Movie Screen"),
      ),
      body: _buildBody(),
      floatingActionButton: _showIcon ? _buildFloating() : null,
    );
  }

  Widget _buildFloating() {
    return FloatingActionButton(
      shape: CircleBorder(),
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

  final _service = PersonService();

  late Future<PersonModel> _futureData = _service.person();

  Widget _buildBody() {
    return Center(
      child: RefreshIndicator(
        onRefresh: () async {
          setState(() {
            _futureData = _service.person();
          });
        },
        child: FutureBuilder<PersonModel>(
          future: _futureData,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return _buildErrorMessage(snapshot.error.toString());
            }

            if (snapshot.connectionState == ConnectionState.done) {
              return _buildGridView(snapshot.data);
            } else {
              return _buildLoading();
            }
          },
        ),
      ),
    );
  }

  Widget _buildLoading() {
    bool isLandscape =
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
          crossAxisCount: _isGridStyle ? (isLandscape ? 4 : 2) : 1,
          childAspectRatio: _isGridStyle ? 2 / 3 : 5 / 4,
        ),
        itemCount: 20,
        itemBuilder: (context, index) {
          return Card(
            child: Column(
              children: [
                Expanded(
                  child: Container(color: Colors.grey.shade200,),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "title title title title title title",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "price price",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildGridView(PersonModel? data) {
    if (data == null) {
      return Center(child: Icon(Icons.list));
    }

    bool isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    double screenWidth = MediaQuery.of(context).size.width;

    final items = data.results;

    return GridView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 1200 ? ((screenWidth - 1200) / 2) : 8,
      ),
      controller: _scroller,
      physics: BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _isGridStyle ? (isLandscape ? 4 : 2) : 1,
        childAspectRatio: _isGridStyle ? 2 / 3 : 5 / 4,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return InkWell(
          onTap: (){
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => PersonDetail(item.id.toString()))
            );
          },
          child: Card(
            child: Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(8),
                    child: item.profilePath != null
                        ? CachedNetworkImage(
                            imageUrl: "https://image.tmdb.org/t/p/w500/" + item.profilePath!,
                            placeholder: (_, _) => Container(color: Colors.grey),
                            errorWidget: (_, _, _) =>
                                Container(color: Colors.grey.shade800),
                            fit: BoxFit.cover,
                            width: double.maxFinite,
                          )
                        : Container(color: Colors.grey.shade800),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // Padding(
                //   padding: const EdgeInsets.all(8.0),
                //   child: Text(
                //     "USD ${item.price}",
                //     maxLines: 1,
                //     overflow: TextOverflow.ellipsis,
                //   ),
                // ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildErrorMessage(String error) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Error $error"),
          FilledButton.icon(
            onPressed: () {
              setState(() {
                _futureData = _service.person();
              });
            },
            label: Text("RETRY"),
          ),
        ],
      ),
    );
  }
}