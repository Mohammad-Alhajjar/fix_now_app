import 'package:flutter/material.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff006065),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/logo.png'),
            const Text(
              'FixNow',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const Text(
              'Professional help, instantly.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Color(0xff7DD4DB)),
            ),
          ],
        ),
      ),
    );
  }
}
