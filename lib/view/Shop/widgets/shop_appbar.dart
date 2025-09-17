import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import 'package:path/path.dart';

import '../../../core/style/colors.dart';

class ProductAppBar extends StatelessWidget implements PreferredSizeWidget {
   ProductAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColor.white,
      elevation: 0,
     title:  Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text( "shop_appbar_cart".tr,
            style: TextStyle(
            color: AppColor.primary_color,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),),
          SizedBox(width: 5),
          Icon(Icons.shopping_cart_outlined),
       ],),
      centerTitle: true,
      actions: [CircleAvatar(backgroundImage: AssetImage('assets/images/logo.jpg'),)],
      scrolledUnderElevation: 0,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

