import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class HandymanDonePasswordScreen extends StatefulWidget {
  final String newPassword;

  const HandymanDonePasswordScreen({super.key, required this.newPassword});

  @override
  State<HandymanDonePasswordScreen> createState() => _HandymanDonePasswordScreenState();
}

class _HandymanDonePasswordScreenState extends State<HandymanDonePasswordScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pop(context, widget.newPassword);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF29496E)),
          onPressed: () {
            Navigator.pop(context, widget.newPassword);
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:  [
            Icon(Icons.check_circle, size: 90, color: Colors.green),
            SizedBox(height: 20),
            Text(
              "done_password_reset_success".tr,
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF29496E),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
