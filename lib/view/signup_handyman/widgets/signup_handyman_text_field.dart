import 'package:flutter/material.dart';

class SignupHandymanTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData? icon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final int maxLines;

  const SignupHandymanTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.icon,
    this.validator,
    this.keyboardType,
    this.maxLines = 1,
  });

  InputDecoration _inputDecoration() {
    return InputDecoration(
      prefixIcon: icon != null ? Icon(icon, color: const Color(0xff29496E)) : null,
      hintText: hint,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: const BorderSide(color: Color(0xff29496E)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: const BorderSide(color: Color(0xff29496E), width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      keyboardType: keyboardType,
      decoration: _inputDecoration(),
    );
  }
}
