import 'package:fani_project/models/handyman_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/style/colors.dart';
import '../../../controllers/favourite_controller.dart';
import '../technician_detail_screen.dart';

class TechnicianCard extends StatelessWidget {
  final String name;
  final String jobTitle;
  final int rate;
  final String imagePath;

  TechnicianCard({
    super.key,
    required this.name,
    required this.jobTitle,
    required this.rate,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final FavouriteController favouriteController = FavouriteController.to;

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
                backgroundImage: AssetImage(imagePath),
                backgroundColor: AppColor.primary_color,
              ),
              SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "label_name".tr + '$name',
                      style: TextStyle(
                        color: AppColor.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "label_job_title".tr + '$jobTitle',
                      style: TextStyle(
                        color: AppColor.white2,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Row(
                          children: List.generate(5, (index) {
                            return Icon(
                              index < rate ? Icons.star : Icons.star_border,
                              color: AppColor.amber,
                              size: 20,
                            );
                          }),
                        ),
                        SizedBox(width: 16),
                        Text(
                          '$rate/5',
                          style: TextStyle(
                            color: AppColor.white,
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
                    backgroundColor: AppColor.white,
                    foregroundColor: AppColor.primary_color,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => TechnicianDetailScreen(
                          name: name,
                          jobTitle: jobTitle,
                          rate: rate,
                          imagePath: imagePath,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    "book_now".tr,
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
                    color: AppColor.white,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: () async {
                      final handymanData = {
                        'name': name,
                        'jobTitle': jobTitle,
                        'rate': rate,
                        'imagePath': imagePath,
                      };

                      final isFav = favouriteController.isFavourite(name);

                      if (isFav) {
                        await favouriteController.removeFromFavourites(name);
                      } else {
                        await favouriteController.addToFavourites(handymanData as HandymanModel);
                      }
                    },
                    icon: Icon(
                      favouriteController.isFavourite(name)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: favouriteController.isFavourite(name)
                          ? AppColor.red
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
  }
}
