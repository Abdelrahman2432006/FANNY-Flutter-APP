import 'package:flutter/material.dart';

class OnboardingButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const OnboardingButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 18,
            color: Color(0xFF29496E),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
