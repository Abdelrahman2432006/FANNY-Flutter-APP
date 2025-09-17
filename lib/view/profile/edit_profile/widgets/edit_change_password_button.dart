import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import '../change_password/change_password_screen.dart';

class EditChangePasswordButton extends StatelessWidget {
  final Function(String) onPasswordChanged;

  const EditChangePasswordButton({super.key, required this.onPasswordChanged});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        side: const BorderSide(
          color: Color(0xFF29496E),
          width: 1,
        ),
      ),
      onPressed: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ChangePasswordScreen()),
        );
        if (result != null && result is String) {
          onPasswordChanged(result);
        }
      },
      child:  Text(
        "edit_btn_change_password".tr,
        style: TextStyle(
            color: Colors.black, fontSize: 15, fontWeight: FontWeight.bold),
      ),
    );
  }
}
