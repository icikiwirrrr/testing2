import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:testing/config.dart';
import 'package:testing/models/KontenPengguna.dart';
import 'package:testing/models/konten.dart';

class ContentService {
  final String _baseUrl =
      '${ApiConfig.baseUrl}'
              '/Content'
          .trim();

  Future<bool> addArticle(Konten data) async {
    final url = Uri.parse('$_baseUrl/addContent');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data.toStore()),
    );

    if (response.statusCode == 200) {
      return true;
    }

    throw Exception('Gagal membuat konten: ${response.body}');
  }

  Future<List<KontenPengguna>> getDataArticles() async {
    final response = await http.get(Uri.parse('$_baseUrl/dataArticles'));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return jsonData
          .map<KontenPengguna>((json) => KontenPengguna.fromJson(json))
          .toList();
    }
    throw Exception('Gagal fetch data articles: ${response.body}');
  }

  Future<List<Konten>> getDataVideos() async {
    final response = await http.get(Uri.parse('$_baseUrl/dataVideos'));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return jsonData.map<Konten>((json) => Konten.fromJson(json)).toList();
    }
    throw Exception('Gagal fetch data videos: ${response.body}');
  }
}
