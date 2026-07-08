import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';


import '../../../../core/services/local_storage_service.dart';

import '../../authentication/presentation/login/login_screen.dart';
import '../data/onboarding_data.dart';
import 'widgets/onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {

  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {

  PageController pageController = PageController();

  int currentIndex = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  Future<void> finishOnboarding() async {

    await LocalStorageService.saveOnBoardingStatus();

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => LoginScreen(),
      ),
    );
  }

  void nextPage() {

    if (currentIndex == onboardingData.length - 1) {

      finishOnboarding();

    } else {

      pageController.nextPage(
        duration: Duration(milliseconds: 400),
        curve: Curves.ease,
      );

    }

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,

      body: SafeArea(

        child: Column(

          children: [

            /// Skip Button

            Padding(

              padding: EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 15,
              ),

              child: Row(

                mainAxisAlignment: MainAxisAlignment.end,

                children: [

                  InkWell(

                    onTap: () {

                      finishOnboarding();

                    },

                    child: Text(

                      "Skip",

                      style: TextStyle(

                        fontSize: 16,

                        fontWeight: FontWeight.w600,

                        color: Color(0xff22C55E),

                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// Pages

            Expanded(

              child: PageView.builder(

                controller: pageController,

                itemCount: onboardingData.length,

                onPageChanged: (index) {

                  setState(() {

                    currentIndex = index;

                  });

                },

                itemBuilder: (context, index) {

                  return OnboardingPage(

                    image: onboardingData[index].image,

                    title: onboardingData[index].title,

                    description: onboardingData[index].description,

                  );

                },

              ),

            ),

            /// Bottom Section

            Padding(

              padding: EdgeInsets.all(25),

              child: Column(

                children: [

                  SmoothPageIndicator(

                    controller: pageController,

                    count: onboardingData.length,

                    effect: ExpandingDotsEffect(

                      activeDotColor: Color(0xff22C55E),

                      dotColor: Colors.grey.shade300,

                      dotHeight: 10,

                      dotWidth: 10,

                      expansionFactor: 3,

                    ),

                  ),

                  SizedBox(height: 35),

                  SizedBox(

                    width: double.infinity,

                    height: 55,

                    child: ElevatedButton(

                      onPressed: () {

                        nextPage();

                      },

                      style: ElevatedButton.styleFrom(

                        backgroundColor: Color(0xff22C55E),

                        shape: RoundedRectangleBorder(

                          borderRadius: BorderRadius.circular(16),

                        ),

                        elevation: 0,

                      ),

                      child: Text(

                        currentIndex == onboardingData.length - 1
                            ? "Get Started"
                            : "Next",

                        style: TextStyle(

                          fontSize: 18,

                          fontWeight: FontWeight.bold,

                          color: Colors.white,

                        ),

                      ),

                    ),

                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}