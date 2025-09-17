import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class HandymanEditSaveButton extends StatelessWidget {
  final VoidCallback onSave;

  const HandymanEditSaveButton({super.key, required this.onSave});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
      onPressed: onSave,
      child:  Text(
        "handyman_edit_profile_btn_save".tr,
        style: TextStyle(
            color: Color(0xFF29496E), fontWeight: FontWeight.bold),
      ),
    );
  }
}
