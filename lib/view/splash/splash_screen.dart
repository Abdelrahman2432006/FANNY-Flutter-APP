import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/style/colors.dart';
import '../../routes/app_routes.dart';
import 'widgets/splash_title.dart';
import 'widgets/splash_image.dart';
import 'widgets/splash_button.dart';
import '../../controllers/app controller/sharedpref_controller.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  final AppController appController = Get.find<AppController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      body: Obx(() {
        if (appController.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _navigateBasedOnState();
        });
        
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                const SizedBox(height: 50),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: const [
                      SplashTitle(),
                      SizedBox(height: 40),
                      SplashImage(),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(bottom: 40.0),
                  child: SplashButton(),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
  
  void _navigateBasedOnState() {
    
    if (appController.isAuthenticated.value) {
      if (appController.userType.value == 'user') {
        Get.offAllNamed(Routes.userHome);
      } else if (appController.userType.value == 'handyman') {
        Get.offAllNamed(Routes.handymanHome);
      } else {
        Get.offAllNamed(Routes.login);
      }
      return;
    }
    
    if (appController.hasSeenOnboarding.value) {
      Get.offAllNamed(Routes.login);
      return;
    }
    
  }
}