import 'package:fani_project/core/style/colors.dart';
import 'package:flutter/material.dart';
import 'widgets/category_header.dart';
import 'widgets/technician_list.dart';

class CategoryScreen extends StatelessWidget {
  final String categoryTitle;
  final String categoryImage;
  final String heroTag;

  CategoryScreen({
    super.key,
    required this.categoryTitle,
    required this.categoryImage,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        backgroundColor: AppColor.white,
        foregroundColor: AppColor.primary_color,
        scrolledUnderElevation: 0,
      ),
      body: Column(
        children: [
          CategoryHeader(
            categoryTitle: categoryTitle,
            categoryImage: categoryImage,
            heroTag: heroTag,
          ),
          Expanded(
            child: TechnicianList(categoryTitle: categoryTitle),
          ),
        ],
      ),
    );
  }
}
