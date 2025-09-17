import 'package:flutter/material.dart';
import 'package:get/Get.dart';

import '../../../core/style/colors.dart';

class HomeRecommended extends StatelessWidget {
  HomeRecommended({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "home_recommended".tr,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
            color: Colors.grey[900],
          ),
        ),
         SizedBox(height: 10),
        Wrap(
          spacing: 10.0,
          runSpacing: 8.0,
          children:  [
            HomeTag(text: "home_tag_plumber".tr),
            HomeTag(text: "home_tag_carpenter".tr),
            HomeTag(text: "home_tag_electrician".tr),
            HomeTag(text: "home_tag_ac".tr),
            HomeTag(text: "home_tag_mechanic".tr),
            HomeTag(text:"home_tag_cleaner".tr),
            HomeTag(text: "home_tag_painter".tr),
          ],
        ),
      ],
    );
  }
}

class HomeTag extends StatelessWidget {
  final String text;
  HomeTag({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color:AppColor.primary_color),
      ),
      child: Text(
        text,
        style: TextStyle(color:AppColor.primary_color, fontSize: 13),
      ),
    );
  }
}
