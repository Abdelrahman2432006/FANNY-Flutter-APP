import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginHandymanPasswordField extends StatelessWidget {
  final TextEditingController controller;
  final RxBool obscure;

  const LoginHandymanPasswordField({
    super.key,
    required this.controller,
    required this.obscure,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() => TextFormField(
      controller: controller,
      obscureText: obscure.value,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "login_handyman_enter_password".tr;
        }
        if (value.length < 8) {
          return "login_handyman_password_short".tr;
        }
        if (value.length > 16) {
          return "login_handyman_password_long".tr;
        }
        return null;
      },
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey.shade300,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        prefixIcon: const Icon(Icons.lock, color: Colors.white),
        suffixIcon: IconButton(
          onPressed: () {
            obscure.value = !obscure.value;
          },
          icon: Icon(
            obscure.value ? Icons.visibility_off : Icons.visibility,
          ),
        ),
        hintText: "login_handyman_password_hint".tr,
      ),
    ));
  }
}
