import 'package:flutter/material.dart';
import '../../Main_handyman_navigtion_screen.dart';
import 'package:get/get.dart';
import '../../../controllers/firebase/auth_controller.dart';
import '../../../controllers/signup controller/handyman_signup_controller.dart';

class SignupHandymanButton extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final bool isPortfolioUploaded;
  final bool isIdFrontUploaded;
  final bool isIdBackUploaded;

  const SignupHandymanButton({
    super.key,
    required this.formKey,
    required this.isPortfolioUploaded,
    required this.isIdFrontUploaded,
    required this.isIdBackUploaded,
  });

  void _handleSignup(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      if (!isPortfolioUploaded || !isIdFrontUploaded || !isIdBackUploaded) {
        Get.snackbar(
            "signup_handyman_error_snackbar".tr,"signup_handyman_snackbar_missing_uploads".tr,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
        return;
      }

      final AuthController authCtrl = Get.find<AuthController>();
      final HandymanSignupController signupCtrl =
          Get.find<HandymanSignupController>();

      String fullName = signupCtrl.fullNameController.text;
      String phone = signupCtrl.phoneController.text;
      String email = signupCtrl.emailController.text;
      String location = signupCtrl.locationController.text;
      String experienceText = signupCtrl.experienceController.text;
      String bio = signupCtrl.bioController.text;
      String nationalId = signupCtrl.nationalIdController.text;
      String username = signupCtrl.usernameController.text;
      String password = signupCtrl.passwordController.text;
      String profession = signupCtrl.selectedProfession.value;

      print('Retrieved email (handyman): "$email"');

      int experience = int.tryParse(experienceText) ?? 0;

      bool success = await authCtrl.signUpHandyman(
        fullName: fullName,
        phone: phone,
        email: email,
        location: location,
        profession: profession,
        experience: experience,
        bio: bio,
        nationalId: nationalId,
        username: username,
        password: password,
      );

      if (success) {
        Get.snackbar("signup_handyman_success_snackbar".tr, "signup_handyman_snackbar_success".tr,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: const Color(0xff29496E),
            colorText: Colors.white);
        Get.offAll(() => const MainHandymanNavigationScreen());
      } else {
        Get.snackbar("signup_handyman_error_snackbar".tr, authCtrl.errorMessage.value,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
      }
    } else {
      Get.snackbar("signup_handyman_error_snackbar".tr, "signup_handyman_snackbar_form_error".tr,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff29496E),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        onPressed: () => _handleSignup(context),
        child: Text(
          "signup_handyman_signup_button".tr,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
