import 'package:fani_project/view/community/community.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/style/colors.dart';
import '../routes/app_routes.dart';
import 'favourite/favourite_screen.dart';
import 'Shop/shop.dart';
import 'home/home_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  late PageController _pageController;

  List<Widget> get _screens => [
    HomeServicesApp(),
    FavouriteScreen(),
    Shop_Screen(),
    Community(),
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
            label: "bottom_nav_home".tr,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite, color: AppColor.primary_color),
            label: "bottom_nav_favourite".tr,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart, color: AppColor.primary_color),
            label: "bottom_nav_shop".tr,
          ),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 14,
              backgroundColor: Colors.transparent,
              child: Image(
                image: AssetImage('assets/images/image_home/comunity_logo.png'),
                fit: BoxFit.cover,
              ),
            ),
            label: "bottom_nav_community".tr,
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
