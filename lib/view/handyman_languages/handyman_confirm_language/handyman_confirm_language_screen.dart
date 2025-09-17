import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../splash/splash_screen.dart';

class HandymanConfirmLanguageScreen extends StatelessWidget {
  final String selectedLang;
  const HandymanConfirmLanguageScreen({super.key, required this.selectedLang});

  void _setLanguage() {
    final box = GetStorage();

    // Save selected language
    box.write('lang', selectedLang);

    // Update locale dynamically
    var locale = Locale(selectedLang);
    Get.updateLocale(locale);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF29496E)),
          onPressed: () {
            _setLanguage();
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) =>  SplashScreen()),
            );
          },
        ),
      ),
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 100),
            const SizedBox(height: 20),
            Text(
              "handyman_confirm_language_success".tr,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF29496E),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Text(
              "handyman_confirm_language_set_to".tr + "[$selectedLang]",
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
