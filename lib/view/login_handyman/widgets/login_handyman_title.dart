import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class LoginHandymanTitle extends StatelessWidget {
  const LoginHandymanTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "login_handyman_title".tr,
        style: TextStyle(
          color: Color(0xff29496E),
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
