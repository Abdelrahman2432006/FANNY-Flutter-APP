import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/firebase/auth_controller.dart';
import '../../../controllers/signin controller/handyman_login_controller.dart';

class LoginHandymanButton extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final VoidCallback onSuccess;

  const LoginHandymanButton(
      {super.key, required this.formKey, required this.onSuccess});

  @override
  Widget build(BuildContext context) {
    final AuthController authCtrl = Get.find<AuthController>();
    final HandymanLoginController loginCtrl =
        Get.find<HandymanLoginController>();

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff29496E),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          padding: const EdgeInsets.symmetric(vertical: 15),
        ),
        onPressed: () async {
          if (formKey.currentState!.validate()) {
            String email = loginCtrl.emailController.text;
            String password = loginCtrl.passwordController.text;

            bool success = await authCtrl.signInHandyman(email, password);
            if (success) {
              Get.snackbar("login_handyman_success_snackbar".tr,
                  "login_handyman_welcome_snackbar".tr,
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: const Color(0xff29496E),
                  colorText: Colors.white);
              onSuccess();
            } else {
              Get.snackbar( "login_handyman_error_snackbar".tr, authCtrl.errorMessage.value,
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red,
                  colorText: Colors.white);
            }
          }
        },
        child:  Text(
            "login_handyman_btn".tr,
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white)),
      ),
    );
  }
}
