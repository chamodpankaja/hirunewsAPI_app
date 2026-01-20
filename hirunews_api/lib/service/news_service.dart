import 'package:hirunews_api/core/constants/api_constant.dart';
import 'package:hirunews_api/core/network/api_client.dart';
import 'package:hirunews_api/models/news_article.dart';

class NewsService {
  final ApiClient _client = ApiClient();

  Future<List<NewsArticle>> getLatestNews() async {
    final response = await _client.get('${ApiConstants.baseUrl}${ApiConstants.latestNews}?limit=10');
    //final response = await _client.get('https://hirunews.vercel.app/api/latest-news?limit=10');
    print(response);

    return (response['data'] as List)
        .map((json) => NewsArticle.fromJson(json))
        .toList();
  }

  Future<NewsArticle> getArticleById(String id) async {
    final response =
        await _client.get('${ApiConstants.baseUrl}${ApiConstants.article}/$id');

    return NewsArticle.fromJson(response['data']);
  }
}
