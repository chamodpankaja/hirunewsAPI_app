import 'package:flutter/material.dart';
import 'package:hirunews_api/models/news_article.dart';
import 'package:hirunews_api/service/news_service.dart';

class NewsProvider extends ChangeNotifier {
  final NewsService _service = NewsService();

  List<NewsArticle> articles = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> fetchLatestNews() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      articles = await _service.getLatestNews();
      errorMessage = null;
    } catch (e) {
      errorMessage = 'Failed to load news: $e';
      articles = [];
      print('Error fetching news: $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
