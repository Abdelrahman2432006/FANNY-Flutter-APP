import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/colors.dart';
import '../../../controllers/search_controller.dart';
import '../../../models/handyman_model.dart';
import '../../../models/product_model.dart';
import '../../../models/category_model.dart';
import '../../category_screen/category_screen.dart';
import '../../category_screen/technician_detail_screen.dart';

class SearchResultsList extends StatelessWidget {
  SearchResultsList({super.key});

  @override
  Widget build(BuildContext context) {
    final searchController = AppSearchController.to;

    return Obx(() {
      if (searchController.searchResults.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.search_off,
                size: 64,
                color: Colors.grey[400],
              ),
              SizedBox(height: 16),
              Text(
                "search_no_results".tr,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "search_try_different".tr,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: searchController.searchResults.length,
        itemBuilder: (context, index) {
          final result = searchController.searchResults[index];
          return _buildSearchResultItem(result);
        },
      );
    });
  }

  Widget _buildSearchResultItem(SearchResult result) {
    switch (result.type) {
      case SearchResultType.handyman:
        return _buildHandymanResult(result);
      case SearchResultType.product:
        return _buildProductResult(result);
      case SearchResultType.category:
        return _buildCategoryResult(result);
      default:
        return SizedBox.shrink();
    }
  }

  Widget _buildHandymanResult(SearchResult result) {
    final handyman = result.data as HandymanModel;
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: EdgeInsets.all(16),
        leading: CircleAvatar(
          radius: 25,
          backgroundImage: AssetImage(handyman.imagePath),
        ),
        title: Text(
          handyman.name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(handyman.jobTitle),
            SizedBox(height: 4),
            Row(
              children: List.generate(5, (index) {
                return Icon(
                  index < handyman.rate ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 16,
                );
              }),
            ),
          ],
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Get.to(() => TechnicianDetailScreen(
            name: handyman.name,
            jobTitle: handyman.jobTitle,
            rate: handyman.rate,
            imagePath: handyman.imagePath,
          ));
        },
      ),
    );
  }

  Widget _buildProductResult(SearchResult result) {
    final product = result.data as ProductModel;
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.grey[200],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              product.imagePath,
              fit: BoxFit.cover,
            ),
          ),
        ),
        title: Text(
          product.name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 4),
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: TextStyle(
                color: AppColor.primary_color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Get.snackbar(
            "search_product".tr,
            '${product.name} - \$${product.price}',
            snackPosition: SnackPosition.BOTTOM,
          );
        },
      ),
    );
  }

  Widget _buildCategoryResult(SearchResult result) {
    final category = result.data as CategoryModel;
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.grey[200],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              category.imagePath,
              fit: BoxFit.cover,
            ),
          ),
        ),
        title: Text(
          category.title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text( "search_service_category".tr),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Get.to(() => CategoryScreen(
            categoryTitle: category.title,
            categoryImage: category.imagePath,
            heroTag: category.heroTag,
          ));
        },
      ),
    );
  }
}
