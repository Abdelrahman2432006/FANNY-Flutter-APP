import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginPasswordField extends StatelessWidget {
  final TextEditingController controller;
  final RxBool obscure;

  const LoginPasswordField({
    super.key,
    required this.controller,
    required this.obscure,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("login_password_label".tr, style: TextStyle(fontSize: 20)),
        Obx(() => TextFormField(
          controller: controller,
          obscureText: obscure.value,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "login_enter_password".tr;
            }
            if (value.length < 8) {
              return "login_password_short".tr;
            }
            if (value.length > 16) {
              return "login_password_long".tr;
            }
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
                obscure.value
                    ? Icons.visibility_off
                    : Icons.visibility,
              ),
            ),
            hintText: "login_password_hint".tr,
          ),
        )),
      ],
    );
  }
}
