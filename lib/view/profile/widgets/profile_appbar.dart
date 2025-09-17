import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class ProfileAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onEdit;

  const ProfileAppBar({super.key, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF29496E),
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        TextButton(
          onPressed: onEdit,
          child:  Text(
            "profile_btn_edit".tr,
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        )
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
