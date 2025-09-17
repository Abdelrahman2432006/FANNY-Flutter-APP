import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/style/colors.dart';
import '../../controllers/home_controller.dart';
import 'widgets/home_appbar.dart';
import 'widgets/home_search_bar.dart';
import 'widgets/home_recommended.dart';
import 'widgets/home_category_grid.dart';
import 'widgets/home_handyman_card.dart';
import 'widgets/home_offer_card.dart';
import 'widgets/home_drawer.dart';

class HomeServicesApp extends StatelessWidget {
  HomeServicesApp({super.key});

  final TextEditingController _controllersearch = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final homeController = HomeController.to;
    
    return Scaffold(
      backgroundColor: AppColor.white,
      drawer: HomeDrawer(),
      appBar: HomeAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(height: 15),
              HomeRecommended(),
              SizedBox(height: 20),
              HomeCategoryGrid(),
              SizedBox(height: 20),
              Text(
                "home_nearby_handymen".tr,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 15),
              Obx(() => Column(
                children: homeController.handymen.map((handyman) => 
                  Padding(
                    padding: EdgeInsets.only(bottom: 10),
                    child: HomeHandymanCard(
                      name: handyman.name,
                      jobTitle: handyman.jobTitle,
                      rate: handyman.rate,
                      imagePath: handyman.imagePath,
                    ),
                  ),
                ).toList(),
              )),
              SizedBox(height: 20),
              Text(
                "home_offers".tr,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 15),
              HomeOfferCard(text: "home_offer_1".tr),
              HomeOfferCard(
                  text:
                  "home_offer_2".tr),
              HomeOfferCard(text: "home_offer_3".tr),
              HomeOfferCard(
                  text: "home_offer_4".tr),
            ],
          ),
        ),
      ),
    );
  }
}
