import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class LoginEmailField extends StatelessWidget {
  final TextEditingController controller;

  const LoginEmailField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("login_email_label".tr,style: TextStyle(fontSize: 20)),
        TextFormField(
          controller: controller,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "login_enter_email".tr;
            }
            if (!value.contains("@") || !value.contains(".com")) {
              return "login_invalid_email".tr;
            }
            return null;
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey.shade300,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            prefixIcon: const Icon(Icons.email),
            hintText: "login_email_hint".tr,
          ),
        ),
      ],
    );
  }
}
