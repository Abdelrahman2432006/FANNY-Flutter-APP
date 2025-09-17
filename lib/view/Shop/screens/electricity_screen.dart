import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/colors.dart';
import '../../../controllers/screen_search_controller.dart';
import '../../search/widgets/dropdown_search_widget.dart';
import '../../home/widgets/home_recommended.dart';
import '../widgets/shop_product_card.dart';
import '../models/shop_product.dart';

class ElectricityScreen extends StatelessWidget {
  ElectricityScreen({super.key}) {
    Get.put(ElectricitySearchController(), tag: 'electricity');
  }

  final TextEditingController _controllersearch_elec = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final electricitySearchController = Get.find<ElectricitySearchController>(tag: 'electricity');
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColor.white,
        foregroundColor: AppColor.primary_color,
        title: Text("electricity_screen_title".tr),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownSearchWidget(
                searchResults: electricitySearchController.searchResults,
                onChanged: (value) => electricitySearchController.updateSearchQuery(value),
                hintText: "electricity_search_label".tr,
                controller: _controllersearch_elec,
              ),
              SizedBox(height: 5,),
              Text(
                "electricity_recommended".tr,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                  color: Colors.grey[900],
                ),
              ),
              SizedBox(height: 10),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children:  [
                  HomeTag(text: "electricity_tag_cable".tr),
                  HomeTag(text: "electricity_tag_switch".tr),
                  HomeTag(text: "electricity_tag_electrician".tr),
                  HomeTag(text: "electricity_tag_junction_box".tr),
                  HomeTag(text: "electricity_tag_wire".tr),
                  HomeTag(text: "electricity_tag_led_strip".tr),
                  HomeTag(text: "electricity_tag_transformer".tr),
                ],
              ),
              SizedBox(height: 8,),
              _buildProductCard(
                name: 'Karim Ahmed',
                product: 'Electrical Panel',
                priceEgyp: 1500,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/electrician.png',
              ),
              _buildProductCard(
                name: 'Salah Mohamed',
                product: 'LED Lights',
                priceEgyp: 300,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/electrician.png',
              ),
              _buildProductCard(
                name: 'Youssef Hassan',
                product: 'Power Socket',
                priceEgyp: 150,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/electrician.png',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductCard({
    required String name,
    required String product,
    required int priceEgyp,
    required String avatarPath,
    required String productImagePath,
  }) {
    return ShopProductCard(
      product: ShopProduct(
        name: name,
        product: product,
        priceEgyp: priceEgyp,
        avatarPath: avatarPath,
        productImagePath: productImagePath,
      ),
    );
  }
}
