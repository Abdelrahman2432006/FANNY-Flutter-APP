import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/colors.dart';
import '../../login/login_screen.dart';

class LoginRedirect extends StatelessWidget {
  const LoginRedirect({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("signup_have_account".tr,
            style: TextStyle(fontWeight: FontWeight.bold)),
        InkWell(
          onTap: () {
            Get.to(() => LoginPage());
          },
          child:  Text(
            "signup_login".tr,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color:AppColor.primary_color,
            ),
          ),
        ),
      ],
    );
  }
}
