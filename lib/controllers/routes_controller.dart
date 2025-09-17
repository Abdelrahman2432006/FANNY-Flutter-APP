import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RoutesController extends GetxController {
  static RoutesController get to => Get.find();

  var currentIndex = 0.obs;

  void changeTab(int index) {
    currentIndex.value = index;
  }

  void navigateToHome() {
    currentIndex.value = 0;
  }

  void navigateToFavourites() {
    currentIndex.value = 1;
  }

  void navigateToShop() {
    currentIndex.value = 2;
  }

  void navigateToCommunity() {
    currentIndex.value = 3;
  }

  void navigateToProfile() {
    currentIndex.value = 4;
  }

  void navigateToCategory(String categoryTitle, String categoryImage, String heroTag) {
    Get.toNamed('/category', arguments: {
      'title': categoryTitle,
      'image': categoryImage,
      'heroTag': heroTag,
    });
  }

  void navigateToTechnicianDetail(String name, String jobTitle, int rate, String imagePath) {
    Get.toNamed('/technician-detail', arguments: {
      'name': name,
      'jobTitle': jobTitle,
      'rate': rate,
      'imagePath': imagePath,
    });
  }

  void navigateToBooking(String name, String jobTitle, int rate, String imagePath) {
    Get.toNamed('/booking', arguments: {
      'name': name,
      'jobTitle': jobTitle,
      'rate': rate,
      'imagePath': imagePath,
    });
  }

  void goBack() {
    Get.back();
  }
}
