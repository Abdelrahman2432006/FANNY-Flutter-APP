import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/colors.dart';
import '../../../controllers/search_controller.dart';
import '../../../models/category_model.dart';

class SearchSuggestions extends StatelessWidget {
  SearchSuggestions({super.key});

  @override
  Widget build(BuildContext context) {
    final searchController = AppSearchController.to;

    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (searchController.recentSearches.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "search_recent".tr,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                TextButton(
                  onPressed: () => searchController.clearRecentSearches(),
                  child: Text(
                    "search_clear_all".tr,
                    style: TextStyle(color: AppColor.primary_color),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Obx(() => Wrap(
              spacing: 8,
              runSpacing: 8,
              children: searchController.recentSearches.map((search) {
                return _buildSuggestionChip(
                  search,
                  Icons.history,
                  () => searchController.selectSearchSuggestion(search),
                  () => searchController.removeRecentSearch(search),
                );
              }).toList(),
            )),
            SizedBox(height: 24),
          ],
          Text(
            "search_popular".tr,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          SizedBox(height: 12),
          Obx(() => Wrap(
            spacing: 8,
            runSpacing: 8,
            children: searchController.popularSearches.map((search) {
              return _buildSuggestionChip(
                search,
                Icons.trending_up,
                () => searchController.selectSearchSuggestion(search),
                null,
              );
            }).toList(),
          )),
          SizedBox(height: 24),
          Text(
            "search_browse_categories".tr,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          SizedBox(height: 12),
          Obx(() => GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
            ),
            itemCount: searchController.allCategories.length,
            itemBuilder: (context, index) {
              final category = searchController.allCategories[index];
              return _buildCategoryCard(category);
            },
          )),
        ],
      ),
    );
  }

  Widget _buildSuggestionChip(
    String text,
    IconData icon,
    VoidCallback onTap,
    VoidCallback? onDelete,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: Colors.grey[600]),
            SizedBox(width: 6),
            Text(
              text,
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 14,
              ),
            ),
            if (onDelete != null) ...[
              SizedBox(width: 4),
              GestureDetector(
                onTap: onDelete,
                child: Icon(
                  Icons.close,
                  size: 16,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(CategoryModel category) {
    return GestureDetector(
      onTap: () => AppSearchController.to.selectSearchSuggestion(category.title),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 40,
              height: 40,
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
            SizedBox(height: 8),
            Text(
              category.title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12,
                color: Colors.grey[800],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
