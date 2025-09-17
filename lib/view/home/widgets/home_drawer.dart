import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import '../../profile/profile_screen.dart';
import 'home_drawer_header.dart';
import 'home_drawer_button.dart';
import '../../login_handyman/login_handyman_screen.dart';
import '../../contact/contact_screen.dart';
import '../../privacy/privacy_screen.dart';
import '../../languages/language_screen.dart';
import '../../logout/logout_screen.dart';
import '../../orders/orders_screen.dart';

class HomeDrawer extends StatelessWidget {
  HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HomeDrawerHeader(),
            SizedBox(height: 20),

            HomeDrawerButton(
              icon: Icons.handyman,
              text: "home_drawer_btn_sign_as_handyman".tr,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) =>  LoginHandymanScreen()));
              },
            ),
            HomeDrawerButton(
              icon: Icons.shopping_bag_outlined,
              text: "home_drawer_btn_my_orders".tr,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => OrdersScreen()));
              },
            ),
            HomeDrawerButton(
              icon: Icons.person_outline,
              text: "home_drawer_btn_profile".tr,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen()));
              },
            ),
            HomeDrawerButton(
              icon: Icons.call,
              text: "home_drawer_btn_contact_us".tr,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ContactScreen()));
              },
            ),
            HomeDrawerButton(
              icon: Icons.privacy_tip,
              text:  "home_drawer_btn_privacy".tr,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => PrivacyScreen()));
              },
            ),
            HomeDrawerButton(
              icon: Icons.language_outlined,
              text: "home_drawer_btn_languages".tr,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => LanguageScreen()));
              },
            ),
            HomeDrawerButton(
              icon: Icons.logout,
              text: "home_drawer_btn_logout".tr,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => LogoutScreen()));
              },
            ),
          ],
        ),
      ),
    );
  }
}