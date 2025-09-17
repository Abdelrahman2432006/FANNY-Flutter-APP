import 'package:flutter/material.dart';

class HandymanProfileAvatar extends StatelessWidget {
  const HandymanProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return const CircleAvatar(
      radius: 50,
      backgroundColor: Colors.white,
      child: Icon(Icons.person, size: 60, color: Color(0xFF29496E)),
    );
  }
}
