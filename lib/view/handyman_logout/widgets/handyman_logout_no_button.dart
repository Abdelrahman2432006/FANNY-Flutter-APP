import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class HandymanLogoutNoButton extends StatelessWidget {
  const HandymanLogoutNoButton({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50),
        side: const BorderSide(color: Color(0xFF29496E)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
      onPressed: () {
        Navigator.pop(context, true);
      },
      child: Text(
        "logout_no".tr,
        style: TextStyle(color: Color(0xFF29496E), fontSize: 16),
      ),
    );
  }
}
