class NewsArticle {
  final String id;
  final String headline;
  final String summary;
  final String thumbnail;
  final String fullText;
  final String category;
  final DateTime publishedDate;
  final String date;

  NewsArticle(
      {required this.id,
      required this.headline,
      required this.summary,
      required this.thumbnail,
      required this.fullText,
      required this.category,
      required this.publishedDate,
      required this.date});

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      id: json['id']?.toString() ?? '',
      headline: json['headline'] ?? '',
      summary: json['summary'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      fullText: json['fullText'] ?? json['summary'] ?? '',
      category: json['category'] ?? 'General',
      publishedDate:
          json['date'] != null ? _parseDate(json['date']) : DateTime.now(),
      date: json['date'] ?? '',
    );
  }

  static DateTime _parseDate(String dateStr) {
    try {
      // Try parsing ISO format first
      return DateTime.parse(dateStr);
    } catch (e) {
      // If it fails, try parsing "DD Month YYYY" format
      try {
        final parts = dateStr.split(' ');
        if (parts.length == 3) {
          final day = int.parse(parts[0]);
          final year = int.parse(parts[2]);
          final monthMap = {
            'January': 1,
            'February': 2,
            'March': 3,
            'April': 4,
            'May': 5,
            'June': 6,
            'July': 7,
            'August': 8,
            'September': 9,
            'October': 10,
            'November': 11,
            'December': 12
          };
          final month = monthMap[parts[1]] ?? 1;
          return DateTime(year, month, day);
        }
      } catch (_) {}
      return DateTime.now();
    }
  }
}
