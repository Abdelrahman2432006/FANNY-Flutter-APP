import 'package:fani_project/core/style/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'technician_card.dart';

class TechnicianList extends StatelessWidget {
  final String categoryTitle;

  TechnicianList({
    super.key,
    required this.categoryTitle,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> technicians = _getTechniciansForCategory(categoryTitle);

    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "technicians_nearby".tr,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: AppColor.primary_color,
            ),
          ),
          SizedBox(height: 15),
          Expanded(
            child: ListView.builder(
              itemCount: technicians.length,
              itemBuilder: (context, index) {
                final technician = technicians[index];
                return TechnicianCard(
                  name: technician['name'],
                  jobTitle: technician['jobTitle'],
                  rate: technician['rate'],
                  imagePath: technician['imagePath'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getTechniciansForCategory(String category) {
    switch (category) {
      case "category_ac_technician":
        return [
          {
            'name': 'Mostafa Ahmed',
            'jobTitle': "category_ac_technician".tr,
            'rate': 4,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
          {
            'name': 'Adham Mahmoud',
            'jobTitle': "category_ac_technician".tr,
            'rate': 3,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
          {
            'name': 'Malek Kamel',
            'jobTitle': "category_ac_technician".tr,
            'rate': 1,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
        ];

      case "category_plumber":
        return [
          {
            'name': 'Ahmed Mohamed',
            'jobTitle': "category_plumber".tr,
            'rate': 4,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
          {
            'name': 'Omar Hassan',
            'jobTitle': "category_plumber".tr,
            'rate': 5,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
          {
            'name': 'Hassan Ali',
            'jobTitle': "category_plumber".tr,
            'rate': 3,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
        ];

      case "category_electrician":
        return [
          {
            'name': 'Karim Ahmed',
            'jobTitle': "category_electrician".tr,
            'rate': 4,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
          {
            'name': 'Salah Mohamed',
            'jobTitle': "category_electrician".tr,
            'rate': 3,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
          {
            'name': 'Youssef Hassan',
            'jobTitle': "category_electrician".tr,
            'rate': 5,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
        ];

      case "category_painter":
        return [
          {
            'name': 'Samir Mohamed',
            'jobTitle': "category_painter".tr,
            'rate': 4,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
          {
            'name': 'Tarek Hassan',
            'jobTitle': "category_painter".tr,
            'rate': 5,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
          {
            'name': 'Nabil Ali',
            'jobTitle': "category_painter".tr,
            'rate': 3,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
        ];

      case "category_carpenter":
        return [
          {
            'name': 'Mahmoud Ali',
            'jobTitle': "category_carpenter".tr,
            'rate': 4,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
          {
            'name': 'Wael Ahmed',
            'jobTitle': "category_carpenter".tr,
            'rate': 3,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
          {
            'name': 'Fadi Hassan',
            'jobTitle': "category_carpenter".tr,
            'rate': 5,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
        ];
      case "category_others":
        return [
          {
            'name': 'Mahmoud Ali',
            'jobTitle': 'Stainless Steel Worker',
            'rate': 4,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
          {
            'name': 'Wael Ahmed',
            'jobTitle': 'Mechanic',
            'rate': 3,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
          {
            'name': 'Fadi Hassan',
            'jobTitle': 'Other',
            'rate': 5,
            'imagePath': 'assets/images/image_home/Ellipse 124.png',
          },
        ];
      default:
        print("Category: $categoryTitle");
        return [];
    }
  }
}
