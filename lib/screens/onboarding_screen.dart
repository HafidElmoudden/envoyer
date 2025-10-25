import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/fonts.dart';
import 'package:envoyer/constants/routes.dart';
import 'package:envoyer/services/caching/onboarding.dart';
import 'package:envoyer/widgets/onboarding/onboarding_indicator.dart';
import 'package:envoyer/widgets/onboarding/onboarding_item.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  OnboardingScreenState createState() => OnboardingScreenState();
}

class OnboardingScreenState extends State<OnboardingScreen> {
  final PageController pageController = PageController();
  int currentPageIndex = 0;
  int numberOfPages = 3;
  Duration nextAnimationDuration = const Duration(milliseconds: 300);
  Curve animationCurve = Curves.linear;
  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: pageController,
                onPageChanged: (int index) {
                  setState(() {
                    currentPageIndex = index;
                  });
                },
                children: const [
                  OnboardingItem(
                    title: 'Welcome to Envoyer',
                    subtitle: 'We are very happy to have you here!',
                    image: 'assets/images/onboard1.svg',
                  ),
                  OnboardingItem(
                    title: 'Makes your life easier',
                    subtitle:
                        'Our main goal is to make you happy and comfortable.',
                    image: 'assets/images/onboard2.svg',
                  ),
                  OnboardingItem(
                    title: 'Get Started',
                    subtitle: 'You can get started right now!',
                    image: 'assets/images/onboard3.svg',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OnboardingIndicator(
                    currentIndex: currentPageIndex,
                    count: numberOfPages,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.black,
                      textStyle: TextStyle(fontFamily: AppFont.fontFamily),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    onPressed: () {
                      if (currentPageIndex == numberOfPages - 1) {
                        OnboardingService.setOnboardingCompleted();
                        Navigator.of(context).pushNamed(Routes.signInScreen);
                      } else {
                        pageController.animateToPage(currentPageIndex + 1,
                            duration: nextAnimationDuration,
                            curve: animationCurve);
                      }
                    },
                    child: Text(currentPageIndex == 2 ? 'Get Started' : 'Next'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}
