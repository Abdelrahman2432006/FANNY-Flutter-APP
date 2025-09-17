import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class NameField extends StatelessWidget {
  final TextEditingController controller;
  const NameField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text("signup_name_label".tr, style: TextStyle(fontSize: 20)),
        TextFormField(
          controller: controller,
          validator: (value) {
            if (value == null || value.isEmpty) return "signup_enter_name".tr;
            if (value.length < 3) return "signup_invalid_name".tr;
            return null;
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey.shade300,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            prefixIcon: Icon(Icons.person),
            hintText: "signup_name_hint".tr,
          ),
        ),
      ],
    );
  }
}
