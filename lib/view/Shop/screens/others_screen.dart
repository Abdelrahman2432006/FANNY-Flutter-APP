import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/colors.dart';
import '../../../controllers/screen_search_controller.dart';
import '../../search/widgets/dropdown_search_widget.dart';
import '../../home/widgets/home_recommended.dart';
import '../widgets/shop_product_card.dart';
import '../models/shop_product.dart';

class OthersScreen extends StatelessWidget {
  OthersScreen({super.key}) {
    Get.put(OthersSearchController(), tag: 'others');
  }

  final TextEditingController _controllersearch_others = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final othersSearchController = Get.find<OthersSearchController>(tag: 'others');
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColor.white,
        foregroundColor: AppColor.primary_color,
        title: Text("others_screen_title".tr),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownSearchWidget(
                searchResults: othersSearchController.searchResults,
                onChanged: (value) => othersSearchController.updateSearchQuery(value),
                hintText: "others_search_label".tr,
                controller: _controllersearch_others,
              ),
              SizedBox(height: 5,),
              Text(
                "others_recommended".tr,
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
                  HomeTag(text: "others_tag_drill".tr),
                  HomeTag(text: "others_tag_hammer".tr),
                  HomeTag(text: "others_tag_screwdriver_set".tr),
                  HomeTag(text: "others_tag_safety_helmet".tr),
                  HomeTag(text:  "others_tag_ladder".tr),
                  HomeTag(text: "others_tag_measuring_tape".tr),
                  HomeTag(text: "others_tag_tool_box".tr),
                ],
              ),
              SizedBox(height: 20),
              _buildProductCard(
                name: 'Mahmoud Ali',
                product: 'Stainless Steel Sheet',
                priceEgyp: 600,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/others.png',
              ),
              _buildProductCard(
                name: 'Wael Ahmed',
                product: 'Mechanic Tools',
                priceEgyp: 1200,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/others.png',
              ),
              _buildProductCard(
                name: 'Fadi Hassan',
                product: 'General Tools',
                priceEgyp: 400,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/others.png',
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
