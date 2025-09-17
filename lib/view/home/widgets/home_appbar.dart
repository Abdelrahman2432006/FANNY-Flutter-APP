import 'package:flutter/material.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      scrolledUnderElevation: 0,
      //leading: const Icon(Icons.menu_rounded, color: Colors.black, size: 30),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 15.0),
          child: CircleAvatar(
            backgroundColor: Colors.transparent,
            radius: 25,
            child: Image.asset("assets/images/logo.jpg"),
          ),
        ),
      ],
    );
  }
}
