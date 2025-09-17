import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/style/colors.dart';
import '../routes/app_routes.dart';
import 'product/product_screen.dart';
import 'handyman_profile/handyman_profile_screen.dart';
import 'handyman_home/handyman_home_screen.dart';

class MainHandymanNavigationScreen extends StatefulWidget {
  const MainHandymanNavigationScreen({super.key});

  @override
  State<MainHandymanNavigationScreen> createState() => _MainHandymanNavigationScreenState();
}

class _MainHandymanNavigationScreenState extends State<MainHandymanNavigationScreen> {
  int _currentIndex = 0;
  late PageController _pageController;

  List<Widget> get _screens => [
    HandymanHomeScreen(),
    ProductScreen(),
    HandymanProfileScreen(),

  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        itemCount: _screens.length,
        itemBuilder: (context, index) => _screens[index],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: AppColor.primary_color,
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          _pageController.animateToPage(
            index,
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: AppColor.primary_color),
            label:  "handyman_nav_home".tr,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart, color: AppColor.primary_color),
            label:  "handyman_nav_product".tr,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: AppColor.primary_color),
            label: "handyman_nav_profile".tr,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed(Routes.search);
        },
        backgroundColor: AppColor.primary_color,
        child: Icon(Icons.search, color: Colors.white),
      ),
    );
  }
}
