import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/colors.dart';
import '../../Main_navigation_screen.dart';
import 'package:fani_project/controllers/firebase/auth_controller.dart';
import 'package:fani_project/controllers/signup%20controller/signup_controller.dart';

class SignUpButton extends StatelessWidget {
  final GlobalKey<FormState> formKey;

  const SignUpButton({super.key, required this.formKey});

  @override
  Widget build(BuildContext context) {
    final AuthController authCtrl = Get.find<AuthController>();
    final SignupController signupCtrl = Get.find<SignupController>();

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.primary_color,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          padding: const EdgeInsets.symmetric(vertical: 15),
        ),
        onPressed: () async {
          if (formKey.currentState!.validate()) {
            String email = signupCtrl.emailController.text;
            String name = signupCtrl.nameController.text;
            String password = signupCtrl.passwordController.text;
            String location = signupCtrl.locationController.text;

            bool success = await authCtrl.signUpUser(
              email: email,
              name: name,
              password: password,
              location: location,
            );

            if (success) {
              Get.snackbar("signup_success_snackbar".tr,
                  "signup_created_snackbar".tr,
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: const Color(0xFF29496E),
                  colorText: Colors.white);
              Get.offAll(() => const MainNavigationScreen());
            } else {
              Get.snackbar( "signup_error_snackbar".tr, authCtrl.errorMessage.value,
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red,
                  colorText: Colors.white);
            }
          }
        },
        child:  Text(
            "signup_btn".tr,
            style: TextStyle(fontSize: 20, color: Colors.white)),
      ),
    );
  }
}
