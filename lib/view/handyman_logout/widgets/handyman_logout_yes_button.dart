import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/route_manager.dart';
import '../../login_handyman/login_handyman_screen.dart';
import '../../../controllers/firebase/auth_controller.dart';
import 'package:get/get.dart';

class HandymanLogoutYesButton extends StatelessWidget {
  const HandymanLogoutYesButton({super.key});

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
        final authController = Get.find<AuthController>();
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
