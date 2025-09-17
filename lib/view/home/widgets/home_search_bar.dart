import 'package:flutter/material.dart';
import 'package:get/Get.dart';

import '../../../core/style/colors.dart';

class HomeSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final Function(String)? onChanged;
  HomeSearchBar({super.key, required this.controller, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: "home_search".tr,
        prefixIcon:  Icon(Icons.search),
        enabledBorder: OutlineInputBorder(
          borderSide:  BorderSide(color: Colors.grey, width: 1.5),
          borderRadius: BorderRadius.circular(25),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide:  BorderSide(
            color:AppColor.primary_color,
            width: 2.5,
          ),
          borderRadius: BorderRadius.circular(25),
        ),
      ),
    );
  }
}
