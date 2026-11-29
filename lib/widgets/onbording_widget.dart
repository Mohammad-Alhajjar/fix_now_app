import 'package:flutter/material.dart';

class OnbordingWidget extends StatelessWidget {
  const OnbordingWidget({
    super.key,
    required this.title,
    required this.content,
    required this.image,
  });

  final String title;
  final String content;
  final String image;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: 358,
            height: 268,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(
            content,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, color: Color(0xff3E4949)),
          ),
        ],
      ),
    );
  }
}
