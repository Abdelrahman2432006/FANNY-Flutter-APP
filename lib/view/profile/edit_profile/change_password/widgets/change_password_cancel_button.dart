import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class ChangePasswordCancelButton extends StatelessWidget {
  const ChangePasswordCancelButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: () => Navigator.pop(context),
        child:  Text(
          "change_password_btn_cancel".tr,
          style: TextStyle(color: Color(0xFF29496E)),
        ),
      ),
    );
  }
}
