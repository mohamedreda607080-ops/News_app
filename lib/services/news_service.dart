import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart';

class NewsService {
  final String apiKey = "58185f84c0a94f61aa67ed6c97b97425";
  Future<List<ArticleModel>> getNews(String category, {int page = 1}) async {
    final url =

        "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=$apiKey";

    final response = await http.get(Uri.parse(url));

    final data = jsonDecode(response.body);

    if (data['status'] != 'ok') {
      print("API Error: ${data['message']}");
      return [];
    }

    List articles = data['articles'] ?? [];

    return articles
        .map((json) => ArticleModel.fromJson(json))
        .toList();
  }

  Future<List<ArticleModel>> searchNews(String query) async {
    final url =
        "https://newsapi.org/v2/everything?q=$query&apiKey=$apiKey";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List articles = data['articles'];

      return articles
          .map((article) => ArticleModel.fromJson(article))
          .toList();
    } else {
      throw Exception("Failed to search news");
    }
  }

}