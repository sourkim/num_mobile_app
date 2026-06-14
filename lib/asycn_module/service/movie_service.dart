import 'package:flutter/foundation.dart';
import 'package:num_lesson/api_key.dart';
import 'package:http/http.dart' as http;

import 'package:num_lesson/asycn_module/model/the_movie_model.dart';
import 'package:num_lesson/asycn_module/model/the_movie_model_detail.dart';

class MovieService {
  final _baseUrl = "https://api.themoviedb.org/3/movie";

  Future<TheMovieModel> read() async {
    try {
      final url = "$_baseUrl/now_playing?api_key=$apiKey";

      final res = await http.get(Uri.parse(url));

      if (res.statusCode == 200) {
        return compute(theMovieModelFromJson, res.body);
      } else {
        throw Exception(
          "Status Code: ${res.statusCode}\n${res.body}",
        );
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<MovieModelDetail> get(String movieId) async {
    try {
      final url = "$_baseUrl/$movieId?api_key=$apiKey";

      final res = await http.get(Uri.parse(url));

      if (res.statusCode == 200) {
        return compute(movieModelDetailFromJson, res.body);
      } else {
        throw Exception(
          "Status Code: ${res.statusCode}\n${res.body}",
        );
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}