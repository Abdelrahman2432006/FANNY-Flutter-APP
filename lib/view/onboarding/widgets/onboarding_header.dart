import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class OnboardingHeader extends StatelessWidget {
  final VoidCallback onSkip;

  const OnboardingHeader({super.key, required this.onSkip});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Row(
          children: [
            Image.asset(
              'assets/images/logo.jpg',
              height: 80,
            ),
            const Spacer(),
            TextButton(
              onPressed: onSkip,
              child:  Text(
                "onboarding_skip".tr,
                style: TextStyle(
                  color: Color(0xFF29496E),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
