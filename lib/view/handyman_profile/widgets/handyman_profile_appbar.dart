import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class HandymanProfileAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onEdit;

  const HandymanProfileAppBar({super.key, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF29496E),
      elevation: 0,
      actions: [
        TextButton(
          onPressed: onEdit,
          child: Text(
            "handyman_profile_edit_button".tr,
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        )
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
