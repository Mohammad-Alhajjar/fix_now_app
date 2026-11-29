import 'package:flutter/material.dart';

import 'views/splash_view.dart';

void main() => runApp(const FixNowApp());

class FixNowApp extends StatelessWidget {
  const FixNowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashView(),
    );
  }
}
