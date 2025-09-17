import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../core/style/colors.dart';
import '../view/Main_navigation_screen.dart';
import '../view/Main_handyman_navigtion_screen.dart';
import '../view/splash/splash_screen.dart';
import '../view/onboarding/onboarding_screen.dart';
import '../view/login/login_screen.dart';
import '../view/category_screen/category_screen.dart';
import '../view/category_screen/technician_detail_screen.dart';
import '../view/category_screen/technician_booking_screen.dart';
import '../view/search/search_screen.dart';

class Routes {
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const home = '/';
  static const userHome = '/user-home';
  static const handymanHome = '/handyman-home';
  static const category = '/category';
  static const technicianDetail = '/technician-detail';
  static const booking = '/booking';
  static const search = '/search';
}

class AppRoutes {
  static final routes = <GetPage>[
    // Auth and onboarding routes
    GetPage(
      name: Routes.splash,
      page: () => SplashScreen(),
    ),
    GetPage(
      name: Routes.onboarding,
      page: () => OnboardingScreen(),
    ),
    GetPage(
      name: Routes.login,
      page: () => LoginPage(),
    ),
    
    // Main navigation routes
    GetPage(
      name: Routes.home,
      page: () => MainNavigationScreen(),
    ),
    GetPage(
      name: Routes.userHome,
      page: () => MainNavigationScreen(),
    ),
    GetPage(
      name: Routes.handymanHome,
      page: () => MainHandymanNavigationScreen(),
    ),
    
    // category routes
    GetPage(
      name: Routes.category,
      page: () {
        final args = Get.arguments as Map<String, dynamic>?;

        if (args == null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Get.offAllNamed('/');
          });
          return MainNavigationScreen();
        }

        return CategoryScreen(
          categoryTitle: args['title'] ?? 'Category',
          categoryImage: args['image'] ?? 'assets/images/image_home/logo.jpg',
          heroTag: args['heroTag'] ?? 'default_hero',
        );
      },
    ),
    GetPage(
      name: Routes.technicianDetail,
      page: () {
        final args = Get.arguments as Map<String, dynamic>?;

        if (args == null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Get.offAllNamed('/');
          });
          return MainNavigationScreen();
        }

        return TechnicianDetailScreen(
          name: args['name'] ?? 'Technician',
          jobTitle: args['jobTitle'] ?? 'Service',
          rate: args['rate'] ?? 0,
          imagePath: args['imagePath'] ?? 'assets/images/image_home/logo.jpg',
        );
      },
    ),
    GetPage(
      name: Routes.booking,
      page: () {
        final args = Get.arguments as Map<String, dynamic>?;

        if (args == null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Get.offAllNamed('/');
          });
          return MainNavigationScreen();
        }

        return TechnicianBookingScreen(
          name: args['name'] ?? 'Technician',
          jobTitle: args['jobTitle'] ?? 'Service',
          rate: args['rate'] ?? 0,
          imagePath: args['imagePath'] ?? 'assets/images/image_home/logo.jpg',
        );
      },
    ),
    GetPage(
      name: Routes.search,
      page: () => SearchScreen(),
    ),
  ];
}
