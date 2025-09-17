import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class HandymanChangePasswordSaveButton extends StatelessWidget {
  final VoidCallback onSave;

  const HandymanChangePasswordSaveButton({super.key, required this.onSave});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF29496E),
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
      onPressed: onSave,
      child:  Text(
        "handyman_change_password_btn_save".tr,
        style: TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }
}
