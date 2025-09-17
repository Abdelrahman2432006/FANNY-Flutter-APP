import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:fani_project/controllers/firebase/auth_controller.dart';
import '../../../core/style/colors.dart';
import '../../../controllers/signin controller/login_controller.dart';

class LoginButton extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final VoidCallback onSuccess;

  const LoginButton({super.key, required this.formKey, required this.onSuccess});

  @override
  Widget build(BuildContext context) {
    final AuthController authCtrl = Get.find<AuthController>();
    final LoginController loginCtrl = Get.find<LoginController>();

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.primary_color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          padding: const EdgeInsets.symmetric(vertical: 15),
        ),
        onPressed: () async {
          if (formKey.currentState!.validate()) {
            String email = loginCtrl.emailController.text;
            String password = loginCtrl.passwordController.text;

            bool success = await authCtrl.signInUser(email, password);
            if (success) {
              Get.snackbar(
                "login_success_snackbar".tr,
                "login_welcome_snackbar".tr,
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: AppColor.primary_color,
                colorText: Colors.white,
              );
              onSuccess();
            } else {
              Get.snackbar(
                "login_error_snackbar".tr,
                authCtrl.errorMessage.value,
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.red,
                colorText: Colors.white,
              );
            }
          }
        },
        child:  Text(
          "login_btn".tr,
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
      ),
    );
  }
}