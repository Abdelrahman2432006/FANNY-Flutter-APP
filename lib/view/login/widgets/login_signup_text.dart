import 'package:flutter/material.dart';
import 'package:get/Get.dart';

import '../../../core/style/colors.dart';

class LoginSignUpText extends StatelessWidget {
  final VoidCallback onSignUp;
  final VoidCallback onHandymanSignIn;

  const LoginSignUpText({super.key, required this.onSignUp , required this.onHandymanSignIn});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          runAlignment: WrapAlignment.center,
          spacing: 3.0, 
        children: [
          Text("login_no_account".tr),
          InkWell(
            onTap: onSignUp,
            child:  Text(
              "login_sign_up".tr,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColor.primary_color,
              ),
            ),
          ),
          Text("login_or".tr),
          InkWell(
            onTap: onHandymanSignIn,
            child: Text(
              "login_sign_in_handyman".tr,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColor.primary_color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
