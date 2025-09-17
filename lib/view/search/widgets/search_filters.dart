import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/colors.dart';
import '../../../controllers/search_controller.dart';

class SearchFilters extends StatelessWidget {
  SearchFilters({super.key});

  @override
  Widget build(BuildContext context) {
    final searchController = AppSearchController.to;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        border: Border(
          bottom: BorderSide(color: Colors.grey[200]!),
        ),
      ),
      child: Obx(() {
        final totalResults = searchController.searchResults.length;
        final handymanResults = searchController.getFilteredResults(SearchResultType.handyman).length;
        final productResults = searchController.getFilteredResults(SearchResultType.product).length;
        final categoryResults = searchController.getFilteredResults(SearchResultType.category).length;

        return Row(
          children: [
            Expanded(
              child: Text(
                '$totalResults'+ "search_results_found".tr,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (handymanResults > 0) ...[
              _buildFilterChip("search_filter_handymen".tr + '($handymanResults)', SearchResultType.handyman),
              SizedBox(width: 8),
            ],
            if (productResults > 0) ...[
              _buildFilterChip("search_filter_products".tr + '($productResults)', SearchResultType.product),
              SizedBox(width: 8),
            ],
            if (categoryResults > 0) ...[
              _buildFilterChip("search_filter_categories".tr + '($categoryResults)', SearchResultType.category),
            ],
          ],
        );
      }),
    );
  }

  Widget _buildFilterChip(String label, SearchResultType type) {
    return GestureDetector(
      onTap: () {
        Get.bottomSheet(
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 16),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: AppSearchController.to.getFilteredResults(type).length,
                    itemBuilder: (context, index) {
                      final result = AppSearchController.to.getFilteredResults(type)[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: AssetImage(result.imagePath),
                        ),
                        title: Text(result.title),
                        subtitle: Text(result.subtitle),
                        onTap: () {
                          Get.back();
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppColor.primary_color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColor.primary_color.withOpacity(0.3)),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColor.primary_color,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
