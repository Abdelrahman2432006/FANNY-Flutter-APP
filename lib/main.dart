import 'package:fani_project/controllers/app_language.dart';
import 'package:fani_project/routes/app_routes.dart';
import 'package:fani_project/view/Main_navigation_screen.dart';
import 'package:fani_project/view/Main_handyman_navigtion_screen.dart';
import 'package:fani_project/view/home/home_screen.dart';
import 'package:fani_project/view/favourite/favourite_screen.dart';
import 'package:fani_project/view/Shop/shop.dart';
import 'package:fani_project/view/languages/translations.dart';
import 'package:fani_project/view/profile/profile_screen.dart';
import 'package:fani_project/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'core/style/colors.dart';
import 'controllers/favourite_controller.dart';
import 'controllers/home_controller.dart';
import 'controllers/category_controller.dart';
import 'controllers/firebase/auth_controller.dart';
import 'controllers/booking_controller.dart';
import 'controllers/shop_controller.dart';
import 'controllers/community_controller.dart';
import 'controllers/routes_controller.dart';
import 'controllers/search_controller.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'controllers/app controller/sharedpref_controller.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://wsygydxmljsfdkojckdb.supabase.co', 
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6IndzeWd5ZHhtbGpzZmRrb2pja2RiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc3NTc1MTIsImV4cCI6MjA3MzMzMzUxMn0.gq3Wg5mb8rnss6-Njp8Z1Qh9g0ch8A9bqqJhSyOCKXY',
  );
  
  await Firebase.initializeApp( 
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  Get.put(AppController());
  Get.put(AuthController());
  Get.put(HomeController());
  Get.put(CategoryController());
  Get.put(FavouriteController());
  Get.put(BookingController());
  Get.put(ShopController());
  Get.put(CommunityController());
  Get.put(RoutesController());
  Get.put(AppSearchController());
  Get.put(AppLanguage());

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AppLanguage>(
        builder: (controller) {

          return GetMaterialApp(
            title: 'Fanny App',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              primaryColor: AppColor.primary_color,
              fontFamily: 'Inter',
            ),
            translations: Translation(),
            locale: Locale(controller.appLocale),
            fallbackLocale: const Locale('en'),
            home: MainNavigationScreen(),
            initialRoute: Routes.splash,
            getPages: AppRoutes.routes,
            unknownRoute: GetPage(
              name: '/unknown',
              page: () => MainNavigationScreen(),
            ),
          );

        },
    );
  }
}
