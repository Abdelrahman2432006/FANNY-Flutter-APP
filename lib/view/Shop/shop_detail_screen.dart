import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import '../../core/style/colors.dart';
import 'widgets/shop_product_card.dart';

class ShopDetailScreen extends StatelessWidget {
  final String title;
  final String? imagePath;

  ShopDetailScreen({super.key, required this.title, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColor.white,
        foregroundColor: AppColor.primary_color,
        title: Text(title),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (imagePath != null)
                Center(
                  child: Image.asset(
                    imagePath!,
                    width: 160,
                    height: 160,
                  ),
                ),
              SizedBox(height: 20),
              Text(
                "shop_detail_fill_content".tr + '$title.',                style: TextStyle(
                  fontSize: 18,
                  color: AppColor.primary_color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
