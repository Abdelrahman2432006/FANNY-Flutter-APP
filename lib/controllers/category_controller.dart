import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/category_model.dart';
import 'routes_controller.dart';

class CategoryController extends GetxController {
  static CategoryController get to => Get.find();

  var selectedCategory = ''.obs;
  var categories = <CategoryModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  void loadCategories() {
    categories.value = [
      CategoryModel(
        title: "category_plumber",
        imagePath: 'assets/images/image_home/plumber.png',
        heroTag: 'plumber_hero',
      ),
      CategoryModel(
        title:  "category_electrician",
        imagePath: 'assets/images/image_home/electrician.png',
        heroTag: 'electrician_hero',
      ),
      CategoryModel(
        title: "category_painter",
        imagePath: 'assets/images/image_home/painter.png',
        heroTag: 'painter_hero',
      ),
      CategoryModel(
        title: "category_carpenter",
        imagePath: 'assets/images/image_home/Carpenter.png',
        heroTag: 'carpenter_hero',
      ),
      CategoryModel(
        title: "category_ac_technician",
        imagePath: 'assets/images/image_home/AC.png',
        heroTag: 'ac_technician_hero',
      ),
      CategoryModel(
        title: "category_others",
        imagePath: 'assets/images/image_home/others.png',
        heroTag: 'others_hero',
      ),
    ];
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void navigateToCategory(String categoryTitle, String categoryImage) {
    String heroTag = _getHeroTag(categoryTitle);
    RoutesController.to.navigateToCategory(categoryTitle, categoryImage, heroTag);
  }

  String _getHeroTag(String categoryTitle) {
    switch (categoryTitle) {
      case "category_plumber":
        return 'plumber_hero';
      case "category_electrician":
        return 'electrician_hero';
      case "category_painter":
        return 'painter_hero';
      case "category_carpenter":
        return 'carpenter_hero';
      case "category_ac_technician":
        return 'ac_technician_hero';
      case "category_others":
        return 'others_hero';
      default:
        return 'default_hero';
    }
  }
}
