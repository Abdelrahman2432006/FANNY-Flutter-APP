import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class EmailField extends StatelessWidget {
  final TextEditingController controller;
  const EmailField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text("signup_email_label".tr, style: TextStyle(fontSize: 20)),
        TextFormField(
          controller: controller,
          validator: (value) {
            if (value == null || value.isEmpty) return "signup_enter_email".tr;
            if (!value.contains("@") || !value.contains(".")) {
              return "signup_invalid_email".tr;
            }
            return null;
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey.shade300,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            prefixIcon:  Icon(Icons.email),
            hintText: "signup_email_hint".tr,
          ),
        ),
      ],
    );
  }
}
