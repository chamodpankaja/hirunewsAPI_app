import 'package:flutter/material.dart';
import 'package:hirunews_api/Screens/spalsh_screen.dart';

void main() {
  runApp(const HiruNewsAPI());
}

class HiruNewsAPI extends StatefulWidget {
  const HiruNewsAPI({super.key});

  @override
  State<HiruNewsAPI> createState() => _HiruNewsAPIState();
}

class _HiruNewsAPIState extends State<HiruNewsAPI> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
