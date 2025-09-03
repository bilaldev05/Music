import 'dart:convert';
import 'package:flutter_api/models/songs.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final http.Client client;
  ApiService({http.Client? client}) : client = client ?? http.Client();

  Future<List<Song>> fetchSongs(String query) async {
    final uri = Uri.parse(
      'https://itunes.apple.com/search?term=$query&entity=song&limit=20',
    );
    final response = await client.get(uri).timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['results'] as List;
      return results.map((e) => Song.fromJson(e)).toList();
    } else {
      throw Exception('Failed to fetch songs: ${response.statusCode}');
    }
  }
}
