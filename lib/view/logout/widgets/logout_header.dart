import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class LogoutHeader extends StatelessWidget {
  const LogoutHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return  Text(
      "logout_header".tr,
      style: TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.bold,
        color: Color(0xFF29496E),
      ),
    );
  }
}
