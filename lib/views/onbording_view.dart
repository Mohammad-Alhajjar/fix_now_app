import 'package:flutter/material.dart';

import '../widgets/onbording_widget.dart';
import 'login_view.dart';

class OnbordingView extends StatefulWidget {
  const OnbordingView({super.key});

  @override
  State<OnbordingView> createState() => OnbordingViewState();
}

class OnbordingViewState extends State<OnbordingView> {
  final pageController = PageController();
  int pageIndex = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF9F9F8),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: 358,
              height: 562,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: PageView(
                      controller: pageController,
                      onPageChanged: (index) =>
                          setState(() => pageIndex = index),
                      children: const [
                        OnbordingWidget(
                          title: 'Book When It Suits You',
                          content:
                              'Choose your preferred date, time, and location, then let a professional handle the rest.',
                          image: 'assets/images/onbording1.png',
                        ),
                        OnbordingWidget(
                          title: 'Choose With Confidence',
                          content:
                              'Compare professionals, ratings, reviews, services, and prices before you book.',
                          image: 'assets/images/onbording2.png',
                        ),
                        OnbordingWidget(
                          title: 'Get It Fixed Fast',
                          content:
                              'Find trusted professionals for all your home and maintenance needs.',
                          image: 'assets/images/onbording3.png',
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 8,
                    children: [
                      for (var index = 0; index < 3; index++)
                        Icon(
                          Icons.circle,
                          size: 8,
                          color: index == pageIndex
                              ? const Color(0xff006065)
                              : const Color(0xffBDC9C9),
                        ),
                    ],
                  ),
                  const SizedBox(height: 56),
                  SizedBox(
                    height: 48,
                    child: FilledButton(
                      onPressed: () {
                        if (pageIndex < 2) {
                          pageController.jumpToPage(pageIndex + 1);
                          return;
                        }
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute<void>(
                            builder: (context) => const LoginView(),
                          ),
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xff006065),
                        foregroundColor: Colors.white,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(4)),
                        ),
                      ),
                      child: Text(pageIndex == 2 ? 'GET STARTED' : 'NEXT'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
