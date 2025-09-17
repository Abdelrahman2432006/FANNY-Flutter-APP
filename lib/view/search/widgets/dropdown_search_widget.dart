import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/search_controller.dart';
import '../../../core/style/colors.dart';
import '../../../controllers/screen_search_controller.dart';
import '../../../models/category_model.dart';
import '../../../models/handyman_model.dart';
import '../../../models/product_model.dart';
import '../../../routes/app_routes.dart';

class DropdownSearchWidget extends StatefulWidget {
  final RxList<SearchResult> searchResults;
  final Function(String) onChanged;
  final String hintText;
  final TextEditingController controller;

  DropdownSearchWidget({
    super.key,
    required this.searchResults,
    required this.onChanged,
    required this.hintText,
    required this.controller,
  });

  @override
  State<DropdownSearchWidget> createState() => _DropdownSearchWidgetState();
}

class _DropdownSearchWidgetState extends State<DropdownSearchWidget> {
  bool _isExpanded = false;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _isExpanded = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: widget.controller,
          focusNode: _focusNode,
          onChanged: (value) {
            widget.onChanged(value);
            setState(() {
              _isExpanded = value.isNotEmpty;
            });
          },
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: TextStyle(color: Colors.grey[400]),
            prefixIcon: Icon(Icons.search, color: AppColor.primary_color),
            suffixIcon: widget.controller.text.isNotEmpty
                ? IconButton(
              icon: Icon(Icons.clear, color: Colors.grey),
              onPressed: () {
                widget.controller.clear();
                widget.onChanged('');
                setState(() {
                  _isExpanded = false;
                });
              },
            )
                : null,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey, width: 1.5),
              borderRadius: BorderRadius.circular(25),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: AppColor.primary_color,
                width: 2.5,
              ),
              borderRadius: BorderRadius.circular(25),
            ),
          ),
        ),
        if (_isExpanded)
          Obx(() {
            if (widget.searchResults.value.isNotEmpty) {
              return Container(
                margin: EdgeInsets.only(top: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: widget.searchResults.value.take(5).map((result) {
                    return GestureDetector(
                      onTap: () {
                        widget.controller.text = result.title;
                        _focusNode.unfocus();
                        setState(() {
                          _isExpanded = false;
                        });
                        _handleResultTap(result);
                      },
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundImage: AssetImage(result.imagePath),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    result.title,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    result.subtitle,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              );
            }
            return SizedBox.shrink();
          }),
      ],
    );
  }

  void _handleResultTap(SearchResult result) {
    switch (result.type) {
      case SearchResultType.handyman:
        final handyman = result.data as HandymanModel;
        Get.toNamed(Routes.technicianDetail, arguments: {
          'name': handyman.name,
          'jobTitle': handyman.jobTitle,
          'rate': handyman.rate,
          'imagePath': handyman.imagePath,
        });
        break;
      case SearchResultType.product:
        final product = result.data as ProductModel;
        Get.snackbar(
          "search_product_selected".tr,
          '${product.name} - \$${product.price}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColor.primary_color,
          colorText: Colors.white,
        );
        break;
      case SearchResultType.category:
        final category = result.data as CategoryModel;
        Get.toNamed(Routes.category, arguments: {
          'title': category.title,
          'image': category.imagePath,
          'heroTag': category.heroTag,
        });
        break;
      default:
        break;
    }
  }
}
