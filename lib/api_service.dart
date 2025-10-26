import 'dart:convert';
import 'package:http/http.dart' as http;
import 'article.dart';

class ApiService {
  final String apiUrl = "https://newsapi.org/v2/everything?q=apple&from=2025-10-25&to=2025-10-25&sortBy=popularity&apiKey=85db40eb2ad34c668dae96efaafebedf"; // ganti dengan URL API kamu

  Future<List<Article>> fetchArticles() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List articles = data['articles'];
      return articles.map((json) => Article.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat berita');
    }
  }
}
