import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/colors.dart';
import '../../../controllers/category_controller.dart';
import '../../category_screen/category_screen.dart';

class HomeCategoryGrid extends StatelessWidget {
  HomeCategoryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "home_categories".tr,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: AppColor.primary_color,
          ),
        ),
        SizedBox(height: 15),
        Obx(() => GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: CategoryController.to.categories.map((category) => 
            GestureDetector(
              onTap: () => CategoryController.to.navigateToCategory(
                category.title,
                category.imagePath,
              ),
              child: Hero(
                tag: category.heroTag,
                child: HomeCategoryItem(
                  title: category.title.tr,
                  imagePath: category.imagePath,
                ),
              ),
            ),
          ).toList(),
        )),
      ],
    );
  }
}

class HomeCategoryItem extends StatelessWidget {
  final String title;
  final String imagePath;
  
  HomeCategoryItem({
    super.key,
    required this.title,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      width: 140,
      decoration: BoxDecoration(
        color: AppColor.primary_color,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Image.asset(
              imagePath,
              height: 90,
              width: 90,
            ),
          ),
          SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(
              color: AppColor.white,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
