import 'package:flutter/foundation.dart';
import 'package:num_lesson/api_key.dart';
import 'package:http/http.dart' as http;
import 'package:num_lesson/asycn_module/model/the_person_model.dart';
import 'package:num_lesson/asycn_module/model/the_person_model_detail.dart';

class PersonService {
  final _baseUrl = "https://api.themoviedb.org/3/person/popular";
  final _detailBaseUrl = "https://api.themoviedb.org/3/person"; 

  Future<PersonModel> person() async {
    try {
      final url = "$_baseUrl?api_key=$apiKey";

      final res = await http.get(Uri.parse(url));

      if (res.statusCode == 200) {
        return compute(personModelFromJson, res.body);
      } else {
        throw Exception(
          "Status Code: ${res.statusCode}\n${res.body}",
        );
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<PersonModelDetail> get(String personId) async {
    try {
      final url = "$_detailBaseUrl/$personId?api_key=$apiKey"; 

      final res = await http.get(Uri.parse(url));

      if (res.statusCode == 200) {
        return compute(personModelDetailFromJson, res.body);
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