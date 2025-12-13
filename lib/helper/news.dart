import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart';

class News {
  List<ArticleModel> news = [];

  Future<List<ArticleModel>> getNews() async {
    final url = Uri.parse(
      "https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=97a871eacbad46b0879d2d9b6e555288",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      var jsonData = jsonDecode(response.body);

      if (jsonData['status'] == "ok") {
        for (var element in jsonData["articles"]) {
          if (element["urlToImage"] != null && element["description"] != null) {
            ArticleModel articleModel = ArticleModel(
              title: element["title"],
              author: element["author"],
              description: element["description"],
              url: element["url"],
              urlToImage: element["urlToImage"],
              publishedAt: element["publishedAt"],
              content: element["content"],
            );

            news.add(articleModel);
          }
        }
      }
      return news; // ✅ FIXED: return your data here
    } else {
      throw Exception("Failed to load news");
    }
  }
}
