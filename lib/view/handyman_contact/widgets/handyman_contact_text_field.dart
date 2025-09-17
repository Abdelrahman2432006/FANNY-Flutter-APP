import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class HandymanContactTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final int maxLines;

  const HandymanContactTextField({
    super.key,
    required this.label,
    required this.controller,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Padding(
          padding: const EdgeInsets.only(bottom: 15),
          child: TextFormField(
            controller: controller,
            maxLines: maxLines,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "contact_validator_enter".tr + "$label";
              }
              return null;
            },
          ),
        ),
      ],
    );
  }
}
