import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/handyman_model.dart';
import '../models/product_model.dart';
import '../models/category_model.dart';
import 'search_controller.dart';

class ScreenSearchController extends GetxController {
  var searchQuery = ''.obs;
  var searchResults = <SearchResult>[].obs;
  var isLoading = false.obs;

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

    searchResults.clear();
    final lowerQuery = query.toLowerCase();

    _searchInData(lowerQuery);
  }

  void _searchInData(String lowerQuery) {
    // This will be overridden by specific screen controllers
  }

  void clearSearch() {
    searchQuery.value = '';
    searchResults.clear();
  }
}

class PaintSearchController extends ScreenSearchController {
  @override
  void _searchInData(String lowerQuery) {
    final paintProducts = [
      ProductModel(
        id: '1',
        name: 'Wall Paint',
        description: 'High quality wall paint',
        price: 400.0,
        imagePath: '',
        category: 'Painting',
        stock: 15,
      ),
      ProductModel(
        id: '2',
        name: 'Paint Brush Set',
        description: 'Professional paint brush set',
        price: 200.0,
        imagePath: '',
        category: 'Painting',
        stock: 20,
      ),
      ProductModel(
        id: '3',
        name: 'Paint Roller',
        description: 'Smooth paint roller',
        price: 100.0,
        imagePath: '',
        category: 'Painting',
        stock: 25,
      ),
    ];

    final paintHandymen = [
      HandymanModel(
        name: 'Samir Mohamed',
        jobTitle: 'Painter',
        rate: 4,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
      HandymanModel(
        name: 'Tarek Hassan',
        jobTitle: 'Painter',
        rate: 5,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
    ];

    paintProducts.forEach((product) {
      if (product.name.toLowerCase().contains(lowerQuery)) {
        searchResults.add(SearchResult(
          type: SearchResultType.product,
          title: product.name,
          subtitle: product.description,
          imagePath: product.imagePath,
          data: product,
        ));
      }
    });

    paintHandymen.forEach((handyman) {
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
  }
}

class PlumberSearchController extends ScreenSearchController {
  @override
  void _searchInData(String lowerQuery) {
    final plumberProducts = [
      ProductModel(
        id: '1',
        name: 'Water Pipe',
        description: 'High quality water pipe',
        price: 250.0,
        imagePath: '',
        category: 'Plumbing',
        stock: 10,
      ),
      ProductModel(
        id: '2',
        name: 'Faucet',
        description: 'Modern faucet design',
        price: 500.0,
        imagePath: '',
        category: 'Plumbing',
        stock: 15,
      ),
    ];

    final plumberHandymen = [
      HandymanModel(
        name: 'Ahmed Mohamed',
        jobTitle: 'Plumber',
        rate: 4,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
      HandymanModel(
        name: 'Omar Hassan',
        jobTitle: 'Plumber',
        rate: 5,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
    ];

    plumberProducts.forEach((product) {
      if (product.name.toLowerCase().contains(lowerQuery)) {
        searchResults.add(SearchResult(
          type: SearchResultType.product,
          title: product.name,
          subtitle: product.description,
          imagePath: product.imagePath,
          data: product,
        ));
      }
    });

    plumberHandymen.forEach((handyman) {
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
  }
}

class CarpentrySearchController extends ScreenSearchController {
  @override
  void _searchInData(String lowerQuery) {
    final carpentryProducts = [
      ProductModel(
        id: '1',
        name: 'Wooden Table',
        description: 'Handcrafted wooden table',
        price: 1200.0,
        imagePath: '',
        category: 'Carpentry',
        stock: 5,
      ),
      ProductModel(
        id: '2',
        name: 'Wooden Chair',
        description: 'Comfortable wooden chair',
        price: 800.0,
        imagePath: '',
        category: 'Carpentry',
        stock: 8,
      ),
    ];

    final carpentryHandymen = [
      HandymanModel(
        name: 'Ahmed Hassan',
        jobTitle: 'Carpenter',
        rate: 4,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
      HandymanModel(
        name: 'Mohamed Ali',
        jobTitle: 'Carpenter',
        rate: 5,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
    ];

    carpentryProducts.forEach((product) {
      if (product.name.toLowerCase().contains(lowerQuery)) {
        searchResults.add(SearchResult(
          type: SearchResultType.product,
          title: product.name,
          subtitle: product.description,
          imagePath: product.imagePath,
          data: product,
        ));
      }
    });

    carpentryHandymen.forEach((handyman) {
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
  }
}

class ACSearchController extends ScreenSearchController {
  @override
  void _searchInData(String lowerQuery) {
    final acProducts = [
      ProductModel(
        id: '1',
        name: 'AC Filter',
        description: 'High quality AC filter',
        price: 150.0,
        imagePath: '',
        category: 'AC',
        stock: 20,
      ),
      ProductModel(
        id: '2',
        name: 'AC Remote',
        description: 'Universal AC remote',
        price: 80.0,
        imagePath: '',
        category: 'AC',
        stock: 15,
      ),
    ];

    final acHandymen = [
      HandymanModel(
        name: 'Youssef Ahmed',
        jobTitle: 'AC Technician',
        rate: 4,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
      HandymanModel(
        name: 'Hassan Ali',
        jobTitle: 'AC Technician',
        rate: 5,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
    ];

    acProducts.forEach((product) {
      if (product.name.toLowerCase().contains(lowerQuery)) {
        searchResults.add(SearchResult(
          type: SearchResultType.product,
          title: product.name,
          subtitle: product.description,
          imagePath: product.imagePath,
          data: product,
        ));
      }
    });

    acHandymen.forEach((handyman) {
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
  }
}

class ElectricitySearchController extends ScreenSearchController {
  @override
  void _searchInData(String lowerQuery) {
    final electricityProducts = [
      ProductModel(
        id: '1',
        name: 'Electrical Panel',
        description: 'Professional electrical panel',
        price: 1500.0,
        imagePath: 'assets/images/shop/wire.png',
        category: 'Electrical',
        stock: 5,
      ),
      ProductModel(
        id: '2',
        name: 'LED Lights',
        description: 'Energy efficient LED lights',
        price: 300.0,
        imagePath: 'assets/images/shop/wire.png',
        category: 'Electrical',
        stock: 20,
      ),
      ProductModel(
        id: '3',
        name: 'Power Socket',
        description: 'High quality power socket',
        price: 150.0,
        imagePath: 'assets/images/shop/wire.png',
        category: 'Electrical',
        stock: 30,
      ),
    ];

    final electricityHandymen = [
      HandymanModel(
        name: 'Karim Ahmed',
        jobTitle: 'Electrician',
        rate: 4,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
      HandymanModel(
        name: 'Salah Mohamed',
        jobTitle: 'Electrician',
        rate: 5,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
      HandymanModel(
        name: 'Youssef Hassan',
        jobTitle: 'Electrician',
        rate: 4,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
    ];

    electricityProducts.forEach((product) {
      if (product.name.toLowerCase().contains(lowerQuery)) {
        searchResults.add(SearchResult(
          type: SearchResultType.product,
          title: product.name,
          subtitle: product.description,
          imagePath: product.imagePath,
          data: product,
        ));
      }
    });

    electricityHandymen.forEach((handyman) {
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
  }
}

class OthersSearchController extends ScreenSearchController {
  @override
  void _searchInData(String lowerQuery) {
    final othersProducts = [
      ProductModel(
        id: '1',
        name: 'Stainless Steel Sheet',
        description: 'High quality stainless steel sheet',
        price: 600.0,
        imagePath: '',
        category: 'Others',
        stock: 10,
      ),
      ProductModel(
        id: '2',
        name: 'Mechanic Tools',
        description: 'Professional mechanic tools set',
        price: 1200.0,
        imagePath: '',
        category: 'Others',
        stock: 8,
      ),
      ProductModel(
        id: '3',
        name: 'General Tools',
        description: 'General purpose tools',
        price: 400.0,
        imagePath: '',
        category: 'Others',
        stock: 15,
      ),
    ];

    final othersHandymen = [
      HandymanModel(
        name: 'Mahmoud Ali',
        jobTitle: 'General Handyman',
        rate: 4,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
      HandymanModel(
        name: 'Wael Ahmed',
        jobTitle: 'Mechanic',
        rate: 5,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
      HandymanModel(
        name: 'Fadi Hassan',
        jobTitle: 'General Handyman',
        rate: 4,
        imagePath: 'assets/images/image_home/Ellipse 124.png',
      ),
    ];

    othersProducts.forEach((product) {
      if (product.name.toLowerCase().contains(lowerQuery)) {
        searchResults.add(SearchResult(
          type: SearchResultType.product,
          title: product.name,
          subtitle: product.description,
          imagePath: product.imagePath,
          data: product,
        ));
      }
    });

    othersHandymen.forEach((handyman) {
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
  }
}
