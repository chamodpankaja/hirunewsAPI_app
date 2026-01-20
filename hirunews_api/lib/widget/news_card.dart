import 'package:flutter/material.dart';
import 'package:hirunews_api/models/news_article.dart';
import 'package:hirunews_api/widget/article_screen.dart';

class NewsCard extends StatelessWidget {
  final NewsArticle article;

  const NewsCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ArticleScreen(articleId: article.id),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.all(10),
        elevation: 4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (article.thumbnail.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ClipRRect(child: Image.network(article.thumbnail),borderRadius: BorderRadius.circular(10),),
              ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                article.headline,
                style:  TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                   color:Color(0xff8a0f0b),
                ),
              ),
            ),
            
             if (article.date != null)
               Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                 child: Text(article.date!),
               )
          ],
        ),
      ),
    );
  }
}