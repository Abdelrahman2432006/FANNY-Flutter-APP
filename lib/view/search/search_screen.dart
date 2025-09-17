import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/style/colors.dart';
import '../../controllers/search_controller.dart';
import 'widgets/search_bar_widget.dart';
import 'widgets/search_results_list.dart';
import 'widgets/search_suggestions.dart';
import 'widgets/search_filters.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});

  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final searchController = AppSearchController.to;

    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        backgroundColor: AppColor.primary_color,
        elevation: 0,
        title: Text(
          "search_title".tr,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          Container(
            color: AppColor.primary_color,
            padding: EdgeInsets.all(16),
            child: SearchBarWidget(
              controller: _searchController,
              onChanged: (value) => searchController.updateSearchQuery(value),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (searchController.searchQuery.value.isEmpty) {
                return SearchSuggestions();
              } else if (searchController.isLoading.value) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColor.primary_color,
                  ),
                );
              } else {
                return Column(
                  children: [
                    SearchFilters(),
                    Expanded(
                      child: SearchResultsList(),
                    ),
                  ],
                );
              }
            }),
          ),
        ],
      ),
    );
  }
}
