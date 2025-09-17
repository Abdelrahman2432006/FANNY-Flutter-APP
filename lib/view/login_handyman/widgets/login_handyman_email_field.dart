import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class LoginHandymanEmailField extends StatelessWidget {
  final TextEditingController controller;

  const LoginHandymanEmailField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "login_handyman_enter_email".tr;
        }
        if (!value.contains("@") || !value.contains(".com")) {
          return  "login_handyman_invalid_email".tr;
        }
        return null;
      },
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey.shade300,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        prefixIcon: const Icon(Icons.email, color: Colors.white),
        hintText: "login_handyman_email_hint".tr,
      ),
    );
  }
}
