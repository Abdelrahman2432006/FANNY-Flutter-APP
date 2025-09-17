import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class HandymanLogoutMessage extends StatelessWidget {
  const HandymanLogoutMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "logout_message".tr,
      style: TextStyle(
        fontSize: 18,
        color: Color(0xFF29496E),
        fontWeight: FontWeight.bold,
      ),
      textAlign: TextAlign.center,
    );
  }
}
