import 'package:flutter/material.dart';
import 'package:hirunews_api/provider/news_provider.dart';
import 'package:hirunews_api/widget/news_card.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff8a0f0b),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Image.asset(
              'assets/hirulogo.png',
              height: 50,
              width: 50,
            ),
            const SizedBox(width: 10),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: const Text(
                'Hiru News',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white
                ),
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator(
              color: Color(0xff8a0f0b),
          ))
          : provider.errorMessage != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline,
                          size: 60, color: Colors.red),
                      const SizedBox(height: 16),
                      Text(
                        provider.errorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: () => provider.fetchLatestNews(),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : provider.articles.isEmpty
                  ? const Center(child: Text('No news available'))
                  : ListView.builder(
                      itemCount: provider.articles.length,
                      itemBuilder: (context, index) {
                        return NewsCard(article: provider.articles[index]);
                      },
                    ),
    );
  }
}
