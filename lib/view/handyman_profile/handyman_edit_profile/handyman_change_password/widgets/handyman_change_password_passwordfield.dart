import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class HandymanChangePasswordPasswordField extends StatelessWidget {
  final TextEditingController controller;
  final bool obscure;
  final VoidCallback onToggle;

  const HandymanChangePasswordPasswordField({
    super.key,
    required this.controller,
    required this.obscure,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "handyman_change_password_error_empty".tr;
        }
        if (value.length < 8) {
          return "handyman_change_password_error_too_short".tr;
        }
        if (value.length > 16) {
          return "handyman_change_password_error_too_long".tr;
        }
        return null;
      },
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        suffixIcon: IconButton(
          icon: Icon(
            obscure ? Icons.visibility_off : Icons.visibility,
            color: Colors.grey,
          ),
          onPressed: onToggle,
        ),
      ),
      style: const TextStyle(color: Color(0xFF29496E)),
    );
  }
}
