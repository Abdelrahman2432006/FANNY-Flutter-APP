import 'package:flutter/material.dart';

class SignupHandymanSectionTitle extends StatelessWidget {
  final String title;
  const SignupHandymanSectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xff29496E),
        ),
      ),
    );
  }
}
