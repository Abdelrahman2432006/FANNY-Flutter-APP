import 'package:flutter/material.dart';

class SignupHandymanLogo extends StatelessWidget {
  const SignupHandymanLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        "assets/images/logo.jpg",
        height: 120,
      ),
    );
  }
}
