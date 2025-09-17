//import 'package:fani_project/view/community/community.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/style/colors.dart';
import '../home/home_screen.dart';
import 'widgets/favourite_list.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColor.white,
        elevation: 0,
        title: Text(
          "your_favourites_title".tr,
          style: TextStyle(
            color: AppColor.primary_color,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          CircleAvatar(backgroundImage: AssetImage('assets/images/logo.jpg'))
        ],
        centerTitle: true,
      ),
      body: const FavouriteList(),
    );
  }
}
