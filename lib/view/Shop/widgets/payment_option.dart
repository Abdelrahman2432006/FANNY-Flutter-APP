import 'package:flutter/material.dart';
import '../../../core/style/colors.dart';

class PaymentOptionCard extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const PaymentOptionCard({
    super.key,
    required this.title, required this.selected,
    required this.onTap, required IconData icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: selected ? AppColor.primary_color.withOpacity(0.1) : Colors.white,
          border: Border.all(
            color: selected ? AppColor.primary_color : Colors.grey[300]!,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              height: 32,
              width: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? AppColor.primary_color : Colors.grey[300],
              ),
              child: Icon(
                Icons.check,
                size: 18,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: selected ? AppColor.primary_color : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
