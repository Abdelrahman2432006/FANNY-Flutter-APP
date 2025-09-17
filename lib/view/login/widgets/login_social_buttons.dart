import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/firebase/auth_controller.dart';
import '../../Main_navigation_screen.dart';

class LoginSocialButtons extends StatelessWidget {
  const LoginSocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authCtrl = Get.find<AuthController>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        const SizedBox(width: 10),
        InkWell(
          onTap: () async {
            bool success = await authCtrl.googleSignInUser();
            if (success) {
              Get.snackbar("login_social_success_title".tr, "login_social_google_msg".tr,
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.green,
                  colorText: Colors.white);
              Get.offAll(() => const MainNavigationScreen());
            } else {
              Get.snackbar("login_social_error_title".tr, authCtrl.errorMessage.value,
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red,
                  colorText: Colors.white);
            }
          },
          child: const CircleAvatar(
            backgroundImage: AssetImage("assets/images/google.jpg"),
            backgroundColor: Colors.white,
            radius: 13,
          ),
        ),
        IconButton(
          onPressed: () {
            Get.snackbar("Info", "Will be available soon",
                snackPosition: SnackPosition.BOTTOM);
          },
          icon: const Icon(Icons.facebook),
          color: Colors.blue,
          iconSize: 30,
        ),
        IconButton(
          onPressed: () {
            Get.snackbar(
                "snackbar_info_title".tr,
                "snackbar_info_msg".tr,
                snackPosition: SnackPosition.BOTTOM);
          },
          icon: const Icon(Icons.apple),
          color: Colors.black,
          iconSize: 30,
        ),
        const SizedBox(width: 10),
      ],
    );
  }
}
