import 'package:fani_project/view/Main_navigation_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/style/colors.dart';
import '../../../controllers/favourite_controller.dart';
import '../../category_screen/technician_detail_screen.dart';

class FavouriteList extends StatelessWidget {
  const FavouriteList({super.key});

  @override
  Widget build(BuildContext context) {
    final FavouriteController favouriteController = FavouriteController.to;

    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "your_favourite_handymen".tr,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColor.primary_color,
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: Obx(() {
              if (favouriteController.isLoading.value) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColor.primary_color,
                  ),
                );
              }

              if (favouriteController.favouriteHandymen.isEmpty) {
                return _buildEmptyState();
              } else {
                return ListView.builder(
                  itemCount: favouriteController.favouriteHandymen.length,
                  itemBuilder: (context, index) {
                    final handyman =
                        favouriteController.favouriteHandymen[index];
                    return Container(
                      margin: EdgeInsets.only(bottom: 15),
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColor.primary_color,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 50,
                                backgroundImage: AssetImage(
                                    handyman.imagePath.isNotEmpty
                                        ? handyman.imagePath
                                        : 'assets/images/logo.jpg'),
                                backgroundColor: Colors.grey[300],
                              ),
                              SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "name_label".tr + '${handyman.name}',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 12),
                                    Text(
                                      "job_title_label".tr + ' ${handyman.jobTitle}',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 14,
                                      ),
                                    ),
                                    SizedBox(height: 12),
                                    Row(
                                      children: [
                                        Row(
                                          children: List.generate(5, (index) {
                                            return Icon(
                                              index < handyman.rate
                                                  ? Icons.star
                                                  : Icons.star_border,
                                              color: Colors.amber,
                                              size: 20,
                                            );
                                          }),
                                        ),
                                        SizedBox(width: 16),
                                        Text(
                                          '${handyman.rate}/5',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    minimumSize: Size(double.infinity, 50),
                                    backgroundColor: Colors.white,
                                    foregroundColor: AppColor.primary_color,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => TechnicianDetailScreen(
                                          name: handyman.name,
                                          jobTitle: handyman.jobTitle,
                                          rate: handyman.rate,
                                          imagePath: handyman.imagePath,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    "book_now_button".tr,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Obx(
                                () => Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: IconButton(
                                    onPressed: () async {
                                      final isFav = favouriteController
                                          .isFavourite(handyman.name);

                                      if (isFav) {
                                        await favouriteController
                                            .removeFromFavourites(
                                                handyman.name);
                                      } else {
                                        await favouriteController
                                            .addToFavourites(handyman);
                                      }
                                    },
                                    icon: Icon(
                                      favouriteController
                                              .isFavourite(handyman.name)
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: favouriteController
                                              .isFavourite(handyman.name)
                                          ? Colors.red
                                          : AppColor.primary_color,
                                      size: 28,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              }
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80,
            color: Colors.grey[400],
          ),
          SizedBox(height: 20),
          Text(
            "no_favourites_yet".tr,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 10),
          Text(
            "add_favourites_instruction".tr,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[500],
            ),
          ),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              Get.offAll(() => MainNavigationScreen());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.primary_color,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: Text(
              "find_handymen_button".tr,
              style: TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
