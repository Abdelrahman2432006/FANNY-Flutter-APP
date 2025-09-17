import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/product_model.dart';

class ShopController extends GetxController {
  static ShopController get to => Get.find();

  var products = <ProductModel>[].obs;
  var cartItems = <ProductModel>[].obs;
  var isLoading = false.obs;
  var selectedCategory = 'All'.obs;

  @override
  void onInit() {
    super.onInit();
    loadProducts();
  }

  void loadProducts() {
    products.value = [
      ProductModel(
        id: '1',
        name: 'Pipe Wrench',
        description: 'Professional pipe wrench for plumbing',
        price: 25.0,
        imagePath: 'assets/images/shop/pipe_wrench.png',
        category: 'Tools',
        stock: 10,
      ),
      ProductModel(
        id: '2',
        name: 'Electrical Wire',
        description: 'High quality electrical wire',
        price: 15.0,
        imagePath: 'assets/images/shop/wire.png',
        category: 'Electrical',
        stock: 20,
      ),
    ];
  }

  void filterByCategory(String category) {
    selectedCategory.value = category;
  }

  List<ProductModel> get filteredProducts {
    if (selectedCategory.value == 'All') {
      return products;
    }
    return products.where((product) => product.category == selectedCategory.value).toList();
  }

  void addToCart(ProductModel product) {
    cartItems.add(product);
    Get.snackbar(
      'Added to Cart',
      '${product.name} added to cart',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  void removeFromCart(ProductModel product) {
    cartItems.remove(product);
    Get.snackbar(
      'Removed from Cart',
      '${product.name} removed from cart',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }

  double get totalPrice {
    return cartItems.fold(0.0, (sum, product) => sum + product.price);
  }

  int get cartItemCount => cartItems.length;
}
