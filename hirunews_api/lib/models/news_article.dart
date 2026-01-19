class NewsArticle {
  final String id;
  final String headline;
  final String summary;
  final String thumbnail;
  final String fullText;
  final String category;
  final DateTime publishedDate;

  NewsArticle({required this.id, required this.headline, required this.summary, required this.thumbnail, required this.fullText, required this.category, required this.publishedDate});


  factory NewsArticle.fromJson(Map<String, dynamic> json) {
   return NewsArticle(
      id: json['id'],
      headline: json['headline'] ?? '',
      summary: json['summary'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      fullText: json['fullText'] ?? '',
      category: json['category'] ?? 'General',
      publishedDate: DateTime.parse(json['publishedDate']),
    );
  }
}


