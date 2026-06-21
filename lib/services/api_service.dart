import 'package:dio/dio.dart';
import '../models/article_model.dart';

class ApiService {
  final Dio _dio = Dio();
  // Menggunakan URL target resmi dengan limit 20 artikel
  final String _url = 'https://api.spaceflightnewsapi.net/v4/articles/?limit=20';

  Future<List<Article>> fetchArticles() async {
    try {
      final response = await _dio.get(_url);
      if (response.statusCode == 200) {
        // Mengambil array dari properti 'results' pada API v4
        List<dynamic> results = response.data['results'];
        return results.map((json) => Article.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print("Error fetching data dari Spaceflight API v4: $e");
      return [];
    }
  }
}