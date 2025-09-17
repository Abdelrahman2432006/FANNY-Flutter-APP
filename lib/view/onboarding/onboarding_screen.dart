import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../login/login_screen.dart';
import 'widgets/onboarding_header.dart';
import 'widgets/onboarding_page.dart';
import '../../controllers/app controller/sharedpref_controller.dart';
import '../../routes/app_routes.dart';

class OnboardingScreen extends StatefulWidget {
  OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  final AppController appController = Get.find<AppController>();
  int _currentPageIndex = 0;

  final List<Map<String, String>> onboardingData = [
    {
      'image': 'assets/images/onboarding1.png',
      'title': "onboarding_title_1".tr,
      'description':
      "onboarding_desc_1".tr,
    },
    {
      'image': 'assets/images/onboarding2.png',
      'title': "onboarding_title_2".tr,
      'description':
      "onboarding_desc_2".tr,
    },
    {
      'image': 'assets/images/onboarding3.png',
      'title': "onboarding_title_3".tr,
      'description':
      "onboarding_desc_3".tr,
    },
  ];

  void _onNextPressed() async {
    if (_currentPageIndex == onboardingData.length - 1) {
      // Mark onboarding as complete
      await appController.completeOnboarding();
      // Navigate to login
      Get.offAllNamed(Routes.login);
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeIn,
      );
    }
  }
  
  void _onSkipPressed() async {
    await appController.completeOnboarding();
    Get.offAllNamed(Routes.login);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          OnboardingHeader(
            onSkip: _onSkipPressed,
          ),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: onboardingData.length,
              onPageChanged: (index) {
                setState(() => _currentPageIndex = index);
              },
              itemBuilder: (context, index) {
                return OnboardingPage(
                  image: onboardingData[index]['image']!,
                  title: onboardingData[index]['title']!,
                  description: onboardingData[index]['description']!,
                  pageIndex: index,
                  totalPages: onboardingData.length,
                  onNextPressed: _onNextPressed,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}