import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class HandymanChangePasswordCancelButton extends StatelessWidget {
  const HandymanChangePasswordCancelButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: () => Navigator.pop(context),
        child:  Text(
          "handyman_change_password_btn_cancel".tr,
          style: TextStyle(color: Color(0xFF29496E)),
        ),
      ),
    );
  }
}
