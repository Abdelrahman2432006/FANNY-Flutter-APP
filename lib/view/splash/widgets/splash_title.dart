import 'package:flutter/material.dart';
import 'package:get/Get.dart';

import '../../../core/style/colors.dart';

class SplashTitle extends StatelessWidget {
  const SplashTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "splash_welcome".tr,
      style: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: AppColor.primary_color,
      ),
    );
  }
}
