import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:num_lesson/asycn_module/model/the_person_model_detail.dart';
import 'package:num_lesson/asycn_module/service/person_service.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../url_util.dart';

class PersonDetail extends StatefulWidget {
  final String personId;

  const PersonDetail(this.personId, {super.key});

  @override
  State<PersonDetail> createState() => _PersonDetailState();
}

class _PersonDetailState extends State<PersonDetail> {
  final _urlUtil = UrlUtil();
  final _service = PersonService();

  late Future<PersonModelDetail> _futureData = _service.get(widget.personId);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Person Detail")),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return RefreshIndicator(
      onRefresh: () async {
        setState(() {
          _futureData = _service.get(widget.personId);
        });
      },
      child: FutureBuilder<PersonModelDetail>(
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

  Widget _buildListView(PersonModelDetail? item) {
    if (item == null) {
      return const Center(child: Icon(Icons.list));
    }

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(8),
      children: [
        // Profile image
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: item.profilePath != null
              ? CachedNetworkImage(
                  imageUrl:
                      "https://image.tmdb.org/t/p/w500/${item.profilePath}",
                  placeholder: (_, __) =>
                      Container(height: 500, color: Colors.grey),
                  errorWidget: (_, __, ___) =>
                      Container(height: 500, color: Colors.grey.shade800),
                  fit: BoxFit.cover,
                  width: double.maxFinite,
                )
              : Container(height: 500, color: Colors.grey.shade800),
        ),

        const SizedBox(height: 8),

        Row(
          children: [
            Expanded(
              child: Card(
                child: ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(
                    item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    item.knownForDepartment,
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

        // Popularity + Gender + Birthday
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.trending_up,
                      color: Colors.amber,
                      size: 20,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      item.popularity.toStringAsFixed(1),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                if (item.birthday != null)
                  Text(
                    "${item.birthday!.year}-"
                    "${item.birthday!.month.toString().padLeft(2, '0')}-"
                    "${item.birthday!.day.toString().padLeft(2, '0')}",
                    style: const TextStyle(color: Colors.grey),
                  ),
                if (item.deathday != null)
                  Text(
                    "† ${item.deathday!.year}-"
                    "${item.deathday!.month.toString().padLeft(2, '0')}-"
                    "${item.deathday!.day.toString().padLeft(2, '0')}",
                    style: const TextStyle(color: Colors.grey),
                  ),
              ],
            ),
          ),
        ),

        if (item.placeOfBirth != null && item.placeOfBirth!.isNotEmpty)
          Card(
            child: ListTile(
              leading: const Icon(Icons.location_on),
              title: Text(item.placeOfBirth!),
            ),
          ),
        if (item.biography.isNotEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Biography",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(item.biography, style: const TextStyle(height: 1.5)),
                ],
              ),
            ),
          ),
        if (item.alsoKnownAs.isNotEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Also Known As",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: item.alsoKnownAs
                        .map((name) => Chip(label: Text(name)))
                        .toList(),
                  ),
                ],
              ),
            ),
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
                    leading: const Icon(Icons.person),
                    title: const Text("Person name placeholder"),
                    subtitle: const Text("Department"),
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
                children: const [Text("99.9"), Text("2000-01-01")],
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Biography",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Biography placeholder text biography placeholder text biography placeholder text.",
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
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
                _futureData = _service.get(widget.personId);
              });
            },
            label: const Text("RETRY"),
          ),
        ],
      ),
    );
  }
}
