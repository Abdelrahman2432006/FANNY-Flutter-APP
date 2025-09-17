import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/colors.dart';
import '../../../controllers/screen_search_controller.dart';
import '../../search/widgets/dropdown_search_widget.dart';
import '../../home/widgets/home_recommended.dart';
import '../widgets/shop_product_card.dart';
import '../models/shop_product.dart';

class CarpentryScreen extends StatelessWidget {
  CarpentryScreen({super.key}) {
    Get.put(CarpentrySearchController(), tag: 'carpentry');
  }

  final TextEditingController _controllersearch_carp = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final carpentrySearchController = Get.find<CarpentrySearchController>(tag: 'carpentry');
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColor.white,
        foregroundColor: AppColor.primary_color,
        title: Text("carpentry_screen_title".tr),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownSearchWidget(
                searchResults: carpentrySearchController.searchResults,
                onChanged: (value) => carpentrySearchController.updateSearchQuery(value),
                hintText: "carpentry_search_label".tr,
                controller: _controllersearch_carp,
              ),
              SizedBox(height: 5,),
              Text(
                "carpentry_recommended".tr,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                  color: Colors.grey[900],
                ),
              ),
              SizedBox(height: 10),
              Wrap(
                spacing: 10.0,
                runSpacing: 8.0,
                children:  [
                  HomeTag(text: "carpentry_tag_chisel".tr),
                  HomeTag(text: "carpentry_tag_mallet".tr),
                  HomeTag(text: "carpentry_tag_file".tr),
                  HomeTag(text: "carpentry_tag_screwdriver".tr),
                  HomeTag(text: "carpentry_tag_manual_saw".tr),
                  HomeTag(text: "carpentry_tag_hammer".tr),
                  HomeTag(text: "carpentry_tag_workbench".tr),
                ],
              ),
              SizedBox(height: 20),
              _buildProductCard(
                name: 'Ahmed Hassan',
                product: 'Wooden Table',
                priceEgyp: 1200,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/Carpenter.png',
              ),
              _buildProductCard(
                name: 'Mohamed Ali',
                product: 'Wooden Chair',
                priceEgyp: 800,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/Carpenter.png',
              ),
              _buildProductCard(
                name: 'Omar Mahmoud',
                product: 'Wooden Cabinet',
                priceEgyp: 2000,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/Carpenter.png',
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
