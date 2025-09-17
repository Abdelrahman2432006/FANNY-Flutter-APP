import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/handyman_model.dart';

class FavouriteController extends GetxController {
  static FavouriteController get to => Get.find();

  var favouriteHandymen = <HandymanModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    favouriteHandymen.value = [];
  }

  Future<void> addToFavourites(HandymanModel handyman) async {
    try {
      bool isAlreadyFavourite = favouriteHandymen.any(
        (item) => item.name == handyman.name,
      );

      if (!isAlreadyFavourite) {
        favouriteHandymen.add(handyman);

        Get.snackbar(
          'Added to Favourites',
          '${handyman.name} has been added to your favourites',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: Duration(seconds: 1),
        );
      } else {
        Get.snackbar(
          'Already in Favourites',
          '${handyman.name} is already in your favourites',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange,
          colorText: Colors.white,
          duration: Duration(seconds: 1),
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to add to favourites',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    }
  }

  Future<void> removeFromFavourites(String handymanName) async {
    try {
      favouriteHandymen.removeWhere((item) => item.name == handymanName);

      Get.snackbar(
        'Removed from Favourites',
        '$handymanName has been removed from your favourites',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to remove from favourites',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 1),
      );
    }
  }

  bool isFavourite(String handymanName) {
    return favouriteHandymen.any((item) => item.name == handymanName);
  }
}
