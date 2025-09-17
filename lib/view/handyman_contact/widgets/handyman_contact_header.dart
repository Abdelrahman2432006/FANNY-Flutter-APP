import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class HandymanContactHeader extends StatelessWidget {
  const HandymanContactHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Image.asset(
            "assets/images/image_home/email.png",
            width: 300,
            height: 150,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 15),
        Text(
          "contact_header".tr,
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Color(0xFF29496E),
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(
            "contact_message".tr,
            style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 25),
      ],
    );
  }
}
