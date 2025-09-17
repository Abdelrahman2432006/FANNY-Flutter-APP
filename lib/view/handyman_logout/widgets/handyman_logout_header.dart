import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class HandymanLogoutHeader extends StatelessWidget {
  const HandymanLogoutHeader({super.key});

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
