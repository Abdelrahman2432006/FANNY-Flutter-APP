import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PasswordField extends StatelessWidget {
  final TextEditingController controller;
  final RxBool obscure;
  const PasswordField({super.key, required this.controller, required this.obscure});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text("signup_password_label".tr, style: TextStyle(fontSize: 20)),
        Obx(() => TextFormField(
          controller: controller,
          obscureText: obscure.value,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return  "signup_enter_password".tr;
            }
            if (value.length < 8) return "signup_password_short".tr;
            if (value.length > 16) return "signup_password_long".tr;
            return null;
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey.shade300,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            prefixIcon:  Icon(Icons.lock),
            suffixIcon: IconButton(
              onPressed: () => obscure.value = !obscure.value,
              icon: Icon(
                obscure.value ? Icons.visibility_off : Icons.visibility,
              ),
            ),
            hintText: "signup_password_hint".tr,
          ),
        )),
      ],
    );
  }
}
