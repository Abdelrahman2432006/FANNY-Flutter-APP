import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../signup_handyman/signup_handyman_screen.dart';


class LoginHandymanSignupText extends StatelessWidget {
  final VoidCallback onSignUp;
  final VoidCallback onUserSignIn;

  const LoginHandymanSignupText({super.key, required this.onSignUp, required this.onUserSignIn});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        runAlignment: WrapAlignment.center,
        spacing: 3.0, 
        children: [
          Text("login_handyman_no_account".tr),
          InkWell(
            onTap: onSignUp,
            child: Text(
              "login_handyman_sign_up".tr,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xff29496E),
              ),
            ),
          ),
          Text("login_handyman_or".tr),
          InkWell(
            onTap: onUserSignIn,
            child: Text(
              "login_handyman_sign_in_user".tr,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xff29496E),
              ),
            ),
          ),
        ],
      ),
    );
  }
}