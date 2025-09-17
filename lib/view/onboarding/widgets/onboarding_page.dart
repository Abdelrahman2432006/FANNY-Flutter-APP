import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import 'onboarding_button.dart';

class OnboardingPage extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final int pageIndex;
  final int totalPages;
  final VoidCallback onNextPressed;

  const OnboardingPage({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.pageIndex,
    required this.totalPages,
    required this.onNextPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top section
        Expanded(
          child: Column(
            children: [
              Image.asset(
                image,
                height: MediaQuery.of(context).size.height * 0.375,
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  totalPages,
                      (index) => Container(
                    height: 10,
                    width: pageIndex == index ? 24 : 10,
                    margin: const EdgeInsets.only(right: 5),
                    decoration: BoxDecoration(
                      color: pageIndex == index
                          ? const Color(0xFF29496E)
                          : Colors.grey,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Bottom section
        Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.375,
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          decoration: const BoxDecoration(
            color: Color(0xFF29496E),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24.0),
              topRight: Radius.circular(24.0),
            ),
          ),
          child: Column(
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 7),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              OnboardingButton(
                label: pageIndex == totalPages - 1
                    ? "onboarding_get_started".tr
                    : "onboarding_next".tr,
                onPressed: onNextPressed,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
