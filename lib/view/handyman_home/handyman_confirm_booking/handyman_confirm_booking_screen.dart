import 'package:flutter/material.dart';
import 'package:get/Get.dart';


class HandymanConfirmBookingScreen extends StatelessWidget {
  const HandymanConfirmBookingScreen({super.key});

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
            Navigator.pop(context,true);
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 100),
            const SizedBox(height: 20),
            Text(
              "handyman_confirm_booking_success".tr,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF29496E),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 50),
            Text(
              "handyman_confirm_booking_details".tr,
              style: const TextStyle(
                fontSize: 18,
                color: Color(0xFF29496E),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
