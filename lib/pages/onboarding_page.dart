import 'package:basic_flutter/models/onboard_model.dart';
import 'package:flutter/material.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  // bool _isLastPage = false;

  //Hilangin Page
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.only(bottom: 80),
        child: PageView.builder(
          controller: _pageController,
          itemCount: onboardingPages.length,
          itemBuilder: (context, index) {
            // final page = onboardingPages[index];
            return Padding(padding: const EdgeInsets.all(40.0));
          },
        ),
      ),
    );
  }
}
