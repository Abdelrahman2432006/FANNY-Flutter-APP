import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class SignupHandymanUploadBox extends StatelessWidget {
  final String title;
  final bool isUploaded;
  final VoidCallback onTap;

  const SignupHandymanUploadBox({
    super.key,
    required this.title,
    required this.isUploaded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 120,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(
              color: isUploaded ? Colors.green : const Color(0xff29496E),
              width: isUploaded ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isUploaded ? Icons.check_circle_outline : Icons.upload_file,
                  size: 50,
                  color: isUploaded ? Colors.green : const Color(0xff29496E),
                ),
                const SizedBox(height: 8),
                Text(
                  isUploaded ? "signup_handyman_uploaded_success".tr : title,
                  style: TextStyle(
                    color: isUploaded ? Colors.green : const Color(0xff29496E),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
