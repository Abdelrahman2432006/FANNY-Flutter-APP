import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class HandymanChangePasswordHeader extends StatelessWidget {
  const HandymanChangePasswordHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset("assets/images/image_home/password.png"),
        const SizedBox(height: 20),
        Text("handyman_change_password_header_reset_title".tr,
            style: TextStyle(
                color: Color(0xFF29496E),
                fontSize: 20,
                fontWeight: FontWeight.bold)),
        Text("handyman_change_password_header_reset_subtitle1".tr,
            style: TextStyle(
                color: Colors.black,
                fontSize: 12,
                fontWeight: FontWeight.bold)),
        Text("handyman_change_password_header_reset_subtitle2".tr,
            style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.bold)),
      ],
    );
  }
}
