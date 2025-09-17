import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class SignupHandymanPasswordField extends StatelessWidget {
  final TextEditingController controller;
  final bool isVisible;
  final VoidCallback onToggle;

  const SignupHandymanPasswordField({
    super.key,
    required this.controller,
    required this.isVisible,
    required this.onToggle,
  });

  InputDecoration _inputDecoration() {
    return InputDecoration(
      prefixIcon: const Icon(Icons.lock, color: Color(0xff29496E)),
      suffixIcon: IconButton(
        icon: Icon(
          isVisible ? Icons.visibility : Icons.visibility_off,
          color: const Color(0xff29496E),
        ),
        onPressed: onToggle,
      ),
      hintText: "signup_handyman_password_hint".tr,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: const BorderSide(color: Color(0xff29496E)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: const BorderSide(color: Color(0xff29496E), width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: !isVisible,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "signup_handyman_password_empty".tr;
        }
        if (value.length < 8) {
          return "signup_handyman_password_short".tr;
        }
        if (value.length > 16) {
          return "signup_handyman_password_long".tr;
        }
        return null;
      },
      decoration: _inputDecoration(),
    );
  }
}
