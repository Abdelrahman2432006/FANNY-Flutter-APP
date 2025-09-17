import 'package:fani_project/view/Main_navigation_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import 'handyman_home_drawer_header.dart';
import 'handyman_home_drawer_button.dart';
import '../../handyman_privacy/handyman_privacy_screen.dart';
import '../../handyman_languages/handyman_language_screen.dart';
import '../../handyman_contact/handyman_contact_screen.dart';
import '../../handyman_logout/handyman_logout_screen.dart';
import '../../../view/login/login_screen.dart';

class HandymanHomeDrawer extends StatelessWidget {
  const HandymanHomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const HandymanHomeDrawerHeader(),
            const SizedBox(height: 20),


            HandymanHomeDrawerButton(
              icon: Icons.person,
              text:   "handyman_home_drawer_login_as_user".tr,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) =>  LoginPage()));
              },
            ),
            HandymanHomeDrawerButton(
              icon: Icons.privacy_tip,
              text: "handyman_home_drawer_privacy".tr,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const HandymanPrivacyScreen()));
              },
            ),
            HandymanHomeDrawerButton(
              icon: Icons.language_outlined,
              text: "handyman_home_drawer_languages".tr,
              onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (_) => const HandymanLanguageScreen()));
              },
            ),
            HandymanHomeDrawerButton(
              icon: Icons.call,
              text: "handyman_home_drawer_contact_us".tr,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const HandymanContactScreen()));
              },
            ),
            HandymanHomeDrawerButton(
              icon: Icons.logout,
              text: "handyman_home_drawer_logout".tr,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const HandymanLogoutScreen()));
              },
            ),


          ],
        ),
      ),
    );
  }
}
