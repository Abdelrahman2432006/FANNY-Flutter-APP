import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/handyman_model.dart';
import '../models/product_model.dart';
import '../models/booking_model.dart';
import '../models/category_model.dart';

class AppSearchController extends GetxController {
  static AppSearchController get to => Get.find();

  var searchQuery = ''.obs;
  var isLoading = false.obs;
  var searchResults = <SearchResult>[].obs;
  var recentSearches = <String>[].obs;
  var popularSearches = <String>[].obs;

  var allHandymen = <HandymanModel>[].obs;
  var allProducts = <ProductModel>[].obs;
  var allBookings = <BookingModel>[].obs;
  var allCategories = <CategoryModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
    _loadPopularSearches();
  }

  void _loadInitialData() {
    allHandymen.value = [
      HandymanModel(
        name: 'Ahmed Mohamed',
        jobTitle: 'Plumber',
        rate: 4,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
      HandymanModel(
        name: 'Mohamed Ali',
        jobTitle: 'Electrician',
        rate: 5,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
      HandymanModel(
        name: 'Omar Hassan',
        jobTitle: 'Carpenter',
        rate: 4,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
      HandymanModel(
        name: 'Youssef Ahmed',
        jobTitle: 'Painter',
        rate: 3,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
    ];

    allProducts.value = [
      ProductModel(
        id: '1',
        name: 'Pipe Wrench',
        description: 'Professional pipe wrench for plumbing',
        price: 25.0,
        imagePath: '',
        category: 'Tools',
        stock: 10,
      ),
      ProductModel(
        id: '2',
        name: 'Electrical Wire',
        description: 'High quality electrical wire',
        price: 15.0,
        imagePath: 'a',
        category: 'Electrical',
        stock: 20,
      ),
      ProductModel(
        id: '3',
        name: 'Paint Brush',
        description: 'Professional paint brush set',
        price: 12.0,
        imagePath: '',
        category: 'Painting',
        stock: 15,
      ),
    ];

    allCategories.value = [
      CategoryModel(
        title: 'Plumber',
        imagePath: 'assets/images/image_home/plumber.png',
        heroTag: 'plumber',
      ),
      CategoryModel(
        title: 'Electrician',
        imagePath: 'assets/images/image_home/electrician.png',
        heroTag: 'electrician',
      ),
      CategoryModel(
        title: 'Carpenter',
        imagePath: 'assets/images/image_home/Carpenter.png',
        heroTag: 'carpenter',
      ),
      CategoryModel(
        title: 'Painter',
        imagePath: 'assets/images/image_home/painter.png',
        heroTag: 'painter',
      ),
      CategoryModel(
        title: 'AC Repair',
        imagePath: 'assets/images/image_home/AC.png',
        heroTag: 'ac_repair',
      ),
    ];
  }

  void _loadPopularSearches() {
    popularSearches.value = [
      'Plumber',
      'Electrician',
      'Carpenter',
      'Painter',
      'AC Repair',
      'Pipe Wrench',
      'Electrical Wire',
      'Paint Brush',
    ];
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
    if (query.isNotEmpty) {
      performSearch(query);
    } else {
      searchResults.clear();
    }
  }

  void performSearch(String query) {
    if (query.isEmpty) {
      searchResults.clear();
      return;
    }

    isLoading.value = true;
    searchResults.clear();

    final lowerQuery = query.toLowerCase();

    allHandymen.forEach((handyman) {
      if (handyman.name.toLowerCase().contains(lowerQuery) ||
          handyman.jobTitle.toLowerCase().contains(lowerQuery)) {
        searchResults.add(SearchResult(
          type: SearchResultType.handyman,
          title: handyman.name,
          subtitle: handyman.jobTitle,
          imagePath: handyman.imagePath,
          data: handyman,
        ));
      }
    });

    allProducts.forEach((product) {
      if (product.name.toLowerCase().contains(lowerQuery) ||
          product.description.toLowerCase().contains(lowerQuery) ||
          product.category.toLowerCase().contains(lowerQuery)) {
        searchResults.add(SearchResult(
          type: SearchResultType.product,
          title: product.name,
          subtitle: product.description,
          imagePath: product.imagePath,
          data: product,
        ));
      }
    });

    allCategories.forEach((category) {
      if (category.title.toLowerCase().contains(lowerQuery)) {
        searchResults.add(SearchResult(
          type: SearchResultType.category,
          title: category.title,
          subtitle: 'Service Category',
          imagePath: category.imagePath,
          data: category,
        ));
      }
    });

    if (!recentSearches.contains(query)) {
      recentSearches.insert(0, query);
      if (recentSearches.length > 10) {
        recentSearches.removeLast();
      }
    }

    isLoading.value = false;
  }

  void clearSearch() {
    searchQuery.value = '';
    searchResults.clear();
  }

  void selectSearchSuggestion(String suggestion) {
    searchQuery.value = suggestion;
    performSearch(suggestion);
  }

  void removeRecentSearch(String search) {
    recentSearches.remove(search);
  }

  void clearRecentSearches() {
    recentSearches.clear();
  }

  List<SearchResult> getFilteredResults(SearchResultType? type) {
    if (type == null) return searchResults;
    return searchResults.where((result) => result.type == type).toList();
  }
}

enum SearchResultType {
  handyman,
  product,
  category,
  booking,
}

class SearchResult {
  final SearchResultType type;
  final String title;
  final String subtitle;
  final String imagePath;
  final dynamic data;

  SearchResult({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.data,
  });
}
