// To parse this JSON data, do
//
//     final personModelDetail = personModelDetailFromJson(jsonString);

import 'dart:convert';

PersonModelDetail personModelDetailFromJson(String str) => PersonModelDetail.fromJson(json.decode(str));

String personModelDetailToJson(PersonModelDetail data) => json.encode(data.toJson());

class PersonModelDetail {
    bool adult;
    List<String> alsoKnownAs;
    String biography;
    DateTime? birthday;
    DateTime? deathday;
    int gender;
    dynamic homepage;
    int id;
    String imdbId;
    String knownForDepartment;
    String name;
    String? placeOfBirth;
    double popularity;
    String? profilePath;

    PersonModelDetail({
        required this.adult,
        required this.alsoKnownAs,
        required this.biography,
        required this.birthday,
        required this.deathday,
        required this.gender,
        required this.homepage,
        required this.id,
        required this.imdbId,
        required this.knownForDepartment,
        required this.name,
        required this.placeOfBirth,
        required this.popularity,
        required this.profilePath,
    });

    factory PersonModelDetail.fromJson(Map<String, dynamic> json) => PersonModelDetail(
        adult: json["adult"] ?? false,
        alsoKnownAs: List<String>.from((json["also_known_as"] ?? []).map((x) => x)),
        biography: json["biography"] ?? "",
        birthday: json["birthday"] != null ? DateTime.tryParse(json["birthday"]) : null,
        deathday: json["deathday"] != null ? DateTime.tryParse(json["deathday"]) : null,
        gender: json["gender"] ?? 0,
        homepage: json["homepage"],
        id: json["id"],
        imdbId: json["imdb_id"] ?? "",
        knownForDepartment: json["known_for_department"] ?? "",
        name: json["name"] ?? "",
        placeOfBirth: json["place_of_birth"],
        popularity: (json["popularity"] ?? 0).toDouble(),
        profilePath: json["profile_path"],
    );

    Map<String, dynamic> toJson() => {
        "adult": adult,
        "also_known_as": List<dynamic>.from(alsoKnownAs.map((x) => x)),
        "biography": biography,
        "birthday": birthday != null
            ? "${birthday!.year.toString().padLeft(4, '0')}-${birthday!.month.toString().padLeft(2, '0')}-${birthday!.day.toString().padLeft(2, '0')}"
            : null,
        "deathday": deathday != null
            ? "${deathday!.year.toString().padLeft(4, '0')}-${deathday!.month.toString().padLeft(2, '0')}-${deathday!.day.toString().padLeft(2, '0')}"
            : null,
        "gender": gender,
        "homepage": homepage,
        "id": id,
        "imdb_id": imdbId,
        "known_for_department": knownForDepartment,
        "name": name,
        "place_of_birth": placeOfBirth,
        "popularity": popularity,
        "profile_path": profilePath,
    };
}