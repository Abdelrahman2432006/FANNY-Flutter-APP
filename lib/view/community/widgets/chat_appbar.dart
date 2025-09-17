import 'package:flutter/material.dart';
import 'package:get/Get.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ChatAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(25),
        ),
      ),
      title: Row(
        children:  [
          CircleAvatar(
            backgroundImage: AssetImage("assets/images/logo.jpg"),
          ),
          SizedBox(width: 10),
          Text(
            "chat_appbar_title".tr,
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      actions: [
        Container(
          height: 25,
          width: 25,
          child: Image.asset('assets/images/app_bar_community.png'),
        ),
        const SizedBox(width: 10),
        Container(
          height: 25,
          width: 25,
          child: Image.asset('assets/images/massege_appbar_community.png'),
        ),
        const SizedBox(width: 10),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
