import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:num_lesson/asycn_module/model/the_movie_model_detail.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../service/movie_service.dart';
import '../url_util.dart';

class MovieDetail extends StatefulWidget {
  final String movieId;

  const MovieDetail(this.movieId, {super.key});

  @override
  State<MovieDetail> createState() => _MovieDetailState();
}
class _MovieDetailState extends State<MovieDetail> {
  final _urlUtil = UrlUtil();
  final _service = MovieService();

  late Future<MovieModelDetail> _futureData = _service.get(widget.movieId);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Movie Detail")),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return RefreshIndicator(
      onRefresh: () async {
        setState(() {
          _futureData = _service.get(widget.movieId);
        });
      },
      child: FutureBuilder<MovieModelDetail>(
        future: _futureData,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return _buildErrorMessage(snapshot.error.toString());
          }
          if (snapshot.connectionState == ConnectionState.done) {
            return _buildListView(snapshot.data);
          } else {
            return _buildSkeletonLoading();
          }
        },
      ),
    );
  }

  Widget _buildListView(MovieModelDetail? item) {
    if (item == null) {
      return const Center(child: Icon(Icons.list));
    }

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(8),
      children: [
        // Poster
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: "https://image.tmdb.org/t/p/w500/${item.posterPath}",
            placeholder: (_, __) => Container(height: 500, color: Colors.grey),
            errorWidget: (_, __, ___) =>
                Container(height: 500, color: Colors.grey.shade800),
            fit: BoxFit.cover,
            width: double.maxFinite,
          ),
        ),

        const SizedBox(height: 8),

        // Title + Call button
        Row(
          children: [
            Expanded(
              child: Card(
                child: ListTile(
                  leading: const Icon(Icons.movie),
                  title: Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    item.originalTitle != item.title
                        ? item.originalTitle
                        : item.originalLanguage.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
            Card(
              color: Theme.of(context).colorScheme.inversePrimary,
              child: IconButton(
                onPressed: () => _urlUtil.open("tel:+85520333444"),
                icon: const Icon(Icons.call),
              ),
            ),
          ],
        ),

        // Rating + Runtime + Release date
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 20),
                    const SizedBox(width: 4),
                    Text(
                      "${item.voteAverage.toStringAsFixed(1)} / 10",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "(${item.voteCount})",
                      style:
                          const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
                if (item.runtime > 0)
                  Row(
                    children: [
                      const Icon(Icons.access_time, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(
                        "${item.runtime} min",
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                Text(
                  "${item.releaseDate.year}-"
                  "${item.releaseDate.month.toString().padLeft(2, '0')}-"
                  "${item.releaseDate.day.toString().padLeft(2, '0')}",
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),

        // Genres
        if (item.genres.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Wrap(
              spacing: 8,
              children: item.genres
                  .map((g) => Chip(label: Text(g.name)))
                  .toList(),
            ),
          ),

        // Tagline
        if (item.tagline.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Text(
              '"${item.tagline}"',
              style: const TextStyle(
                fontStyle: FontStyle.italic,
                color: Colors.grey,
              ),
            ),
          ),

        // Overview
        if (item.overview.isNotEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Overview",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(item.overview, style: const TextStyle(height: 1.5)),
                ],
              ),
            ),
          ),

        const SizedBox(height: 8),

        // Watch Now
        FilledButton.icon(
          onPressed: () {},
          label: const Text("WATCH NOW"),
          icon: const FaIcon(FontAwesomeIcons.play),
        ),

        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildSkeletonLoading() {
    return Skeletonizer(
      child: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          Container(width: double.maxFinite, height: 500, color: Colors.grey),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: ListTile(
                    leading: const Icon(Icons.movie),
                    title: const Text("Movie title placeholder"),
                    subtitle: const Text("Original title"),
                  ),
                ),
              ),
              Card(
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.call),
                ),
              ),
            ],
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("8.5 / 10 (1234)"),
                  Text("120 min"),
                  Text("2024-01-01"),
                ],
              ),
            ),
          ),
          Wrap(
            spacing: 8,
            children: const [
              Chip(label: Text("Action")),
              Chip(label: Text("Drama")),
            ],
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("Overview",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  SizedBox(height: 8),
                  Text(
                      "Overview placeholder text overview placeholder text overview placeholder text overview placeholder text."),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () {},
            label: const Text("WATCH NOW"),
            icon: const FaIcon(FontAwesomeIcons.play),
          ),
        ],
      ),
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
                _futureData = _service.get(widget.movieId);
              });
            },
            label: const Text("RETRY"),
          ),
        ],
      ),
    );
  }
}