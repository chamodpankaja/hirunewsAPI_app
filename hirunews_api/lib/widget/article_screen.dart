import 'package:flutter/material.dart';
import 'package:hirunews_api/models/news_article.dart';
import 'package:hirunews_api/service/news_service.dart';

class ArticleScreen extends StatefulWidget {
  final String articleId;

  const ArticleScreen({super.key, required this.articleId});

  @override
  State<ArticleScreen> createState() => _ArticleScreenState();
}

class _ArticleScreenState extends State<ArticleScreen> {
  final NewsService _service = NewsService();
  NewsArticle? article;

  @override
  void initState() {
    super.initState();
    loadArticle();
  }

  Future<void> loadArticle() async {
    article = await _service.getArticleById(widget.articleId);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (article == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color:Color(0xff8a0f0b),)),
      );
    }

    return Scaffold(
      appBar: AppBar(
         backgroundColor:Color(0xff8a0f0b),
        
        title: Text(article!.category,style: TextStyle(color: Colors.white),)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              article!.headline,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color:Color(0xff8a0f0b),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(child: Image.network(  article!.thumbnail),borderRadius: BorderRadius.circular(10),),
            ),
            const SizedBox(height: 10),
            Text(article!.fullText),
          ],
        ),
      ),
    );
  }
}
