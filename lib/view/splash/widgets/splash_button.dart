import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/colors.dart';
import '../../../routes/app_routes.dart';
import '../../../controllers/app controller/sharedpref_controller.dart';

class SplashButton extends StatelessWidget {
  const SplashButton({super.key});

  @override
  Widget build(BuildContext context) {
    final AppController appController = Get.find<AppController>();
    
    return Obx(() {
      // Only show button for first-time users
      if (appController.isAuthenticated.value || appController.hasSeenOnboarding.value) {
        return const SizedBox.shrink(); 
      }
      
      return SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: () {
            Get.toNamed(Routes.onboarding);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColor.primary_color,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child:  Text(
            "splash_continue".tr,
            style: TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      );
    });
  }
}