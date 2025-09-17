import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class ChangePasswordHeader extends StatelessWidget {
  const ChangePasswordHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset("assets/images/image_home/password.png"),
        const SizedBox(height: 20),
        Text("change_password_header_title".tr,
            style: TextStyle(
                color: Color(0xFF29496E),
                fontSize: 20,
                fontWeight: FontWeight.bold)),
        Text("change_password_header_desc_1".tr,
            style: TextStyle(
                color: Colors.black,
                fontSize: 12,
                fontWeight: FontWeight.bold)),
        Text("change_password_header_desc_2".tr,
            style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.bold)),
      ],
    );
  }
}
