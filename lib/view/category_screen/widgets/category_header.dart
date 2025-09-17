import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/colors.dart';


class CategoryHeader extends StatelessWidget {
  final String categoryTitle;
  final String categoryImage;
  final String heroTag;

  CategoryHeader({
    super.key,
    required this.categoryTitle,
    required this.categoryImage,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Hero(
        tag: heroTag,
        child: Container(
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
                  categoryImage,
                  height: 90,
                  width: 90,
                ),
              ),
              SizedBox(height: 10),
              Text(
                categoryTitle.tr,
                style: TextStyle(
                  color: AppColor.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
