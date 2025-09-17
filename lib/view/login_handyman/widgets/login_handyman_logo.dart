import 'package:flutter/material.dart';

class LoginHandymanLogo extends StatelessWidget {
  const LoginHandymanLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        "assets/images/logo.jpg",
        width: 200,
        height: 200,
      ),
    );
  }
}
