// Model for TMDB GET /movie/{movie_id}
// https://developer.themoviedb.org/reference/movie-details

import 'dart:convert';

MovieModelDetail movieModelDetailFromJson(String str) =>
    MovieModelDetail.fromJson(json.decode(str));

String movieModelDetailToJson(MovieModelDetail data) =>
    json.encode(data.toJson());

class MovieModelDetail {
  final int id;
  final String title;
  final String originalTitle;
  final String originalLanguage;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final double popularity;
  final double voteAverage;
  final int voteCount;
  final DateTime releaseDate;
  final bool adult;
  final bool video;
  final int runtime;
  final String status;
  final String tagline;
  final List<Genre> genres;

  MovieModelDetail({
    required this.id,
    required this.title,
    required this.originalTitle,
    required this.originalLanguage,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.popularity,
    required this.voteAverage,
    required this.voteCount,
    required this.releaseDate,
    required this.adult,
    required this.video,
    required this.runtime,
    required this.status,
    required this.tagline,
    required this.genres,
  });

  factory MovieModelDetail.fromJson(Map<String, dynamic> json) =>
      MovieModelDetail(
        id: json["id"],
        title: json["title"] ?? "",
        originalTitle: json["original_title"] ?? "",
        originalLanguage: json["original_language"] ?? "",
        overview: json["overview"] ?? "",
        posterPath: json["poster_path"] ?? "",
        backdropPath: json["backdrop_path"] ?? "",
        popularity: (json["popularity"] ?? 0).toDouble(),
        voteAverage: (json["vote_average"] ?? 0).toDouble(),
        voteCount: json["vote_count"] ?? 0,
        releaseDate: json["release_date"] != null && json["release_date"] != ""
            ? DateTime.parse(json["release_date"])
            : DateTime.now(),
        adult: json["adult"] ?? false,
        video: json["video"] ?? false,
        runtime: json["runtime"] ?? 0,
        status: json["status"] ?? "",
        tagline: json["tagline"] ?? "",
        genres: json["genres"] != null
            ? List<Genre>.from(json["genres"].map((x) => Genre.fromJson(x)))
            : [],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "original_title": originalTitle,
        "original_language": originalLanguage,
        "overview": overview,
        "poster_path": posterPath,
        "backdrop_path": backdropPath,
        "popularity": popularity,
        "vote_average": voteAverage,
        "vote_count": voteCount,
        "release_date":
            "${releaseDate.year.toString().padLeft(4, '0')}-${releaseDate.month.toString().padLeft(2, '0')}-${releaseDate.day.toString().padLeft(2, '0')}",
        "adult": adult,
        "video": video,
        "runtime": runtime,
        "status": status,
        "tagline": tagline,
        "genres": List<dynamic>.from(genres.map((x) => x.toJson())),
      };
}

class Genre {
  final int id;
  final String name;

  Genre({required this.id, required this.name});

  factory Genre.fromJson(Map<String, dynamic> json) =>
      Genre(id: json["id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}