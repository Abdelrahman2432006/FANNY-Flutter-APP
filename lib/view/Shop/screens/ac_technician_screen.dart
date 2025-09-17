import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/colors.dart';
import '../../../controllers/screen_search_controller.dart';
import '../../search/widgets/dropdown_search_widget.dart';
import '../../home/widgets/home_recommended.dart';
import '../widgets/shop_product_card.dart';
import '../models/shop_product.dart';

class ACTechnicianScreen extends StatelessWidget {
  ACTechnicianScreen({super.key}) {
    Get.put(ACSearchController(), tag: 'ac');
  }

  final TextEditingController _controllersearch_ac = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final acSearchController = Get.find<ACSearchController>(tag: 'ac');
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColor.white,
        foregroundColor: AppColor.primary_color,
        title:  Text("ac_services_title".tr),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownSearchWidget(
                searchResults: acSearchController.searchResults,
                onChanged: (value) => acSearchController.updateSearchQuery(value),
                hintText: "ac_services_search".tr,
                controller: _controllersearch_ac,
              ),
              SizedBox(height: 5,),
              Text(
                "ac_services_recommended".tr,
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
                  HomeTag(text: "ac_services_tag_clamp_meter".tr),
                  HomeTag(text: "ac_services_tag_wrenches".tr),
                  HomeTag(text: "ac_services_tag_tube_cutter".tr),
                  HomeTag(text:  "ac_services_tag_refrigerant_scale".tr),
                  HomeTag(text: "ac_services_tag_manifold_gauge_set".tr),
                  HomeTag(text: "ac_services_tag_allen_keys".tr),
                  HomeTag(text:  "ac_services_tag_tube_cutter".tr),
                ],
              ),

              SizedBox(height: 20),
              _buildProductCard(
                name: 'Mostafa Ahmed',
                product: 'AC Unit',
                priceEgyp: 3000,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/AC.png',
              ),
              _buildProductCard(
                name: 'Adham Mahmoud',
                product: 'AC Filter',
                priceEgyp: 150,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/AC.png',
              ),
              _buildProductCard(
                name: 'Malek Kamel',
                product: 'AC Remote',
                priceEgyp: 200,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/AC.png',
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
