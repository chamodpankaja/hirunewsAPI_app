import 'package:flutter/material.dart';
import 'package:hirunews_api/Screens/Home/home.dart';
import 'package:hirunews_api/Screens/spalsh_screen.dart';
import 'package:hirunews_api/provider/news_provider.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NewsProvider()..fetchLatestNews(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Hiru News',
        theme: ThemeData(primarySwatch: Colors.red),
        home: SplashScreen(),
      ),
    );
  }
}
