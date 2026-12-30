import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:mobile/movie.dart';

class Api {
  final String BASEURL = 'http://10.0.2.2:8000/';

  Future<List<Movie>> getMovies() async {
    final response = await http.get(Uri.parse('${BASEURL}movies/'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data as List).map((item) => Movie.fromJson(item)).toList();
    }

    throw Exception('Failed to load movies');
  }

  Future<void> updateWatched(int movieId, bool watched) async {
    final response = await http.patch(
      Uri.parse('${BASEURL}movies/${movieId}/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'watched': watched}),
    );
    if (response.statusCode == 200) {
      print('Movie updated successfully');
    } else {
      print('Error: ${response.statusCode}');
      print(response.body);
    }
  }

  Future<void> deleteMovie(int movieId) async {
    final response = await http.delete(
      Uri.parse('${BASEURL}movies/${movieId}/'),
    );

    if (response.statusCode != 204) {
      throw Exception('Delete failed: ${response.statusCode} ${response.body}');
    }
  }

  Future<void> addMovie(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('${BASEURL}movies/create/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );

    if (response.statusCode != 201) {
      throw Exception(
        'Failed to add movie: ${response.statusCode} ${response.body}',
      );
    }
  }
}
