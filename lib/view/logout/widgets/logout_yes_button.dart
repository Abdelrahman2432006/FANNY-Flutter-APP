import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../controllers/firebase/auth_controller.dart';

class LogoutYesButton extends StatelessWidget {
  const LogoutYesButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF29496E),
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
      onPressed: () {
        final AuthController authController = Get.find<AuthController>();
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("logout_success_snackbar".tr)),
        );
        
        authController.signOut();
      },
      child:  Text(
        "logout_yes".tr,
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}