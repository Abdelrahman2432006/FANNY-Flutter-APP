import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/handyman_model.dart';

class HomeController extends GetxController {
  static HomeController get to => Get.find();

  var searchQuery = ''.obs;
  var isLoading = false.obs;
  var handymen = <HandymanModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadHandymen();
  }

  void loadHandymen() {
    handymen.value = [
      HandymanModel(
        name: 'Ahmed Mohamed',
        jobTitle: 'Plumber',
        rate: 4,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
    ];
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  void clearSearch() {
    searchQuery.value = '';
  }
}
