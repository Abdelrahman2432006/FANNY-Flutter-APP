//handyman_done_edit_profile_screen.dart
import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class HandymanDoneEditProfileScreen extends StatefulWidget {
  final Map<String, dynamic> updatedData;

  const HandymanDoneEditProfileScreen({super.key, required this.updatedData});

  @override
  State<HandymanDoneEditProfileScreen> createState() => _HandymanDoneEditProfileScreenState();
}

class _HandymanDoneEditProfileScreenState extends State<HandymanDoneEditProfileScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pop(context, widget.updatedData);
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
            Navigator.pop(context, widget.updatedData);
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, size: 90, color: Colors.green),
            SizedBox(height: 20),
            Text(
              "done_edit_profile_success".tr,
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
