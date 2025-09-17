import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'handyman_confirm_language/handyman_confirm_language_screen.dart';

class HandymanLanguageScreen extends StatelessWidget {
  const HandymanLanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "handyman_language_title".tr,
          style: TextStyle(color: Color(0xFF29496E), fontSize: 25),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF29496E)),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            Text(
              "handyman_language_choose".tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF29496E),
              ),
            ),
            const SizedBox(height: 40),
            // Arabic Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF29496E),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const HandymanConfirmLanguageScreen(selectedLang: "ar"),
                  ),
                );
              },
              child:  Text(
                "handyman_language_arabic".tr,
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            const SizedBox(height: 20),
            // English Button
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF29496E)),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const HandymanConfirmLanguageScreen(selectedLang: "en"),
                  ),
                );
              },
              child:  Text(
                "handyman_language_english".tr,
                style: TextStyle(color: Color(0xFF29496E), fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}