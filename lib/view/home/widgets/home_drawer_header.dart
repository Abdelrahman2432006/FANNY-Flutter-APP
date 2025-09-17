import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import '../../../core/style/colors.dart';

class HomeDrawerHeader extends StatelessWidget {
  HomeDrawerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColor.primary_color,
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: AppColor.white,
                child: Icon(Icons.person, size: 50, color: AppColor.primary_color),
              ),
              IconButton(
                icon: Icon(Icons.wb_sunny_outlined, color: AppColor.white),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("home_drawer_snackbar_switch_theme".tr)),
                  );
                },
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            "home_drawer_label_your_name".tr,
            style: TextStyle(
              color: AppColor.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }
}
