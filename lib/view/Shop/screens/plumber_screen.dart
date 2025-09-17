import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/colors.dart';
import '../../../controllers/screen_search_controller.dart';
import '../../search/widgets/dropdown_search_widget.dart';
import '../../home/widgets/home_recommended.dart';
import '../widgets/shop_product_card.dart';
import '../models/shop_product.dart';

class PlumberScreen extends StatelessWidget {
  PlumberScreen({super.key}) {
    Get.put(PlumberSearchController(), tag: 'plumber');
  }

  final TextEditingController _controllersearch_plumb = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final plumberSearchController = Get.find<PlumberSearchController>(tag: 'plumber');
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColor.white,
        foregroundColor: AppColor.primary_color,
        title: Text("plumber_screen_title".tr),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownSearchWidget(
                searchResults: plumberSearchController.searchResults,
                onChanged: (value) => plumberSearchController.updateSearchQuery(value),
                hintText:"plumber_screen_search".tr,
                controller: _controllersearch_plumb,
              ),
              SizedBox(height: 5,),
              Text(
                "plumber_screen_recommended".tr,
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
                  HomeTag(text: "plumber_tag_pipe".tr),
                  HomeTag(text: "plumber_tag_faucet".tr),
                  HomeTag(text: "plumber_tag_valve".tr),
                  HomeTag(text: "plumber_tag_shower".tr),
                  HomeTag(text: "plumber_tag_sink".tr),
                  HomeTag(text: "plumber_tag_toilet".tr),
                  HomeTag(text:  "plumber_tag_pump".tr),
                ],
              ),
              SizedBox(height: 20),
              _buildProductCard(
                name: 'Ahmed Mohamed',
                product: 'Water Pipe',
                priceEgyp: 250,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/plumber.png',
              ),
              _buildProductCard(
                name: 'Omar Hassan',
                product: 'Faucet',
                priceEgyp: 500,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/plumber.png',
              ),
              _buildProductCard(
                name: 'Hassan Ali',
                product: 'Water Tank',
                priceEgyp: 800,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/plumber.png',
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
