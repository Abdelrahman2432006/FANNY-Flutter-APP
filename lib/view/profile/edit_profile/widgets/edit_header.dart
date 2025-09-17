import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class EditHeader extends StatelessWidget {
  const EditHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children:  [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("edit_label_title".tr,
              style: TextStyle(
                  color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Icon(Icons.edit, color: Colors.white),
          ],
        ),
        SizedBox(height: 15),
        CircleAvatar(
          radius: 50,
          backgroundColor: Colors.white,
          child: Icon(Icons.person, size: 60, color: Color(0xFF29496E)),
        ),
        SizedBox(height: 8),
        Text("edit_label_profile_photo".tr,
          style: TextStyle(color: Colors.white, fontSize: 14),
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
