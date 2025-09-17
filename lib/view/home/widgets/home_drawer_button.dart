import 'package:flutter/material.dart';
import '../../../core/style/colors.dart';

class HomeDrawerButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  HomeDrawerButton({
    super.key,
    required this.icon,
    required this.text,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.primary_color,
          minimumSize: Size(double.infinity, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        onPressed: onTap,
        child: Row(
          children: [
            Icon(icon, color: AppColor.white),
            SizedBox(width: 30),
            Text(
              text,
              style: TextStyle(color: AppColor.white, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
