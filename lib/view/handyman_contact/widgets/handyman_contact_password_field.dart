import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class HandymanContactPasswordField extends StatefulWidget {
  final TextEditingController controller;
  const HandymanContactPasswordField({super.key, required this.controller});

  @override
  State<HandymanContactPasswordField> createState() => _HandymanContactPasswordFieldState();
}

class _HandymanContactPasswordFieldState extends State<HandymanContactPasswordField> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("contact_label_password".tr,
            style: TextStyle(
                color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Padding(
          padding: const EdgeInsets.only(bottom: 15),
          child: TextFormField(
            controller: widget.controller,
            obscureText: _obscurePassword,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              suffixIcon: IconButton(
                icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility),
                onPressed: () {
                  setState(() => _obscurePassword = !_obscurePassword);
                },
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) return "contact_validator_enter_password".tr;
              if (value.length < 8) return "contact_validator_password_short".tr;
              if (value.length > 16) return"contact_validator_password_long".tr;
              return null;
            },
          ),
        ),
      ],
    );
  }
}
