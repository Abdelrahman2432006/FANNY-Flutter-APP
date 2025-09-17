import 'package:flutter/material.dart';
import 'package:get/Get.dart';

import '../../../core/style/colors.dart';
import '../screens/carpentry_screen.dart';
import '../screens/electricity_screen.dart';
import '../screens/painter_screen.dart';
import '../screens/ac_technician_screen.dart';
import '../screens/plumber_screen.dart';
import '../screens/others_screen.dart';

class ProductList extends StatelessWidget {
  const ProductList({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "shop_available_services".tr,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColor.primary_color,
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: ListView(
              children: [
                _buildServiceCard(
                  "shop_service_carpentry".tr,
                  Image.asset('assets/images/image_home/Carpenter.png'),
                  context,
                ),
                SizedBox(height: 16),
                _buildServiceCard(
                  "shop_service_electricity".tr,
                  Image.asset('assets/images/image_home/electrician.png'),
                  context,
                ),
                SizedBox(height: 16),
                _buildServiceCard(
                  "shop_service_painter".tr,
                  Image.asset('assets/images/image_home/painter.png'),
                  context,
                ),
                SizedBox(height: 16),
                _buildServiceCard(
                  "shop_service_ac_technician".tr,
                  Image.asset('assets/images/image_home/AC.png'),
                  context,
                ),
                SizedBox(height: 16),
                _buildServiceCard(
                  "shop_service_plumber".tr,
                  Image.asset('assets/images/image_home/plumber.png'),
                  context,
                ),
                SizedBox(height: 16),
                _buildServiceCard(
                  "shop_service_others".tr,
                  Image.asset('assets/images/image_home/others.png'),
                  context,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(
      String serviceName, Widget image, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Widget targetScreen;
        if (serviceName == "shop_service_carpentry".tr) {
          targetScreen = CarpentryScreen();
        } else if (serviceName == "shop_service_electricity".tr) {
          targetScreen = ElectricityScreen();
        } else if (serviceName == "shop_service_painter".tr) {
          targetScreen = PainterScreen();
        } else if (serviceName == "shop_service_ac_technician".tr) {
          targetScreen = ACTechnicianScreen();
        } else if (serviceName == "shop_service_plumber".tr) {
          targetScreen = PlumberScreen();
        } else if (serviceName == "shop_service_others".tr) {
          targetScreen = OthersScreen();
        } else {
          targetScreen = CarpentryScreen();
        }


        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => targetScreen,
          ),
        );
      },
      child: Container(
        width: double.infinity,
        height: 80,
        decoration: BoxDecoration(
          color: AppColor.primary_color,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              SizedBox(width: 40, height: 40, child: image),
              SizedBox(width: 20),
              Expanded(
                child: Text(
                  serviceName,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.white.withOpacity(0.7),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
