import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/colors.dart';
import '../../../controllers/screen_search_controller.dart';
import '../../search/widgets/dropdown_search_widget.dart';
import '../../home/widgets/home_recommended.dart';
import '../widgets/shop_product_card.dart';
import '../models/shop_product.dart';

class PainterScreen extends StatelessWidget {
  PainterScreen({super.key}) {
    Get.put(PaintSearchController(), tag: 'paint');
  }

  final TextEditingController _controllersearch_paint = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final paintSearchController = Get.find<PaintSearchController>(tag: 'paint');
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColor.white,
        foregroundColor: AppColor.primary_color,
        title: Text( "painter_screen_title".tr),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownSearchWidget(
                searchResults: paintSearchController.searchResults,
                onChanged: (value) => paintSearchController.updateSearchQuery(value),
                hintText: "painter_search_label".tr,
                controller: _controllersearch_paint,
              ),
              SizedBox(height: 10,),
              Text(
                "painter_recommended".tr,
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
                  HomeTag(text: "painter_tag_brush".tr),
                  HomeTag(text: "painter_tag_can".tr),
                  HomeTag(text:  "painter_tag_ladder".tr),
                  HomeTag(text:"painter_tag_sprayer".tr),
                  HomeTag(text: "painter_tag_putty".tr),
                  HomeTag(text: "painter_tag_mixing".tr),
                  HomeTag(text: "painter_tag_brush".tr),
                ],
              ),

              SizedBox(height: 20),
              _buildProductCard(
                name: 'Samir Mohamed',
                product: 'Wall Paint',
                priceEgyp: 400,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/painter.png',
              ),
              _buildProductCard(
                name: 'Tarek Hassan',
                product: 'Paint Brush Set',
                priceEgyp: 200,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/painter.png',
              ),
              _buildProductCard(
                name: 'Nabil Ali',
                product: 'Paint Roller',
                priceEgyp: 100,
                avatarPath: 'assets/images/image_home/Ellipse 124.png',
                productImagePath: 'assets/images/image_home/painter.png',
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
