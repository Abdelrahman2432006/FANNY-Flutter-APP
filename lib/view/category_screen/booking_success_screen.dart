import 'package:fani_project/view/orders/orders_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../core/style/colors.dart';
import '../Main_navigation_screen.dart';

class BookingSuccessScreen extends StatelessWidget {
  final String name;
  final String jobTitle;
  final String service;
  final DateTime date;
  final TimeOfDay time;
  final double total;

  BookingSuccessScreen({
    super.key,
    required this.name,
    required this.jobTitle,
    required this.service,
    required this.date,
    required this.time,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Success Animation/Icon
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_circle,
                    size: 80,
                    color: Colors.green,
                  ),
                ),
                SizedBox(height: 32),
        
                // Success Message
                Text(
                  "success_title".tr,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColor.primary_color,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),

                Text(
                  "success_message".tr,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[700],
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40),
        
                // Booking Details Card
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColor.gray2,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: AppColor.primary_color),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "booking_details".tr,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColor.primary_color,
                        ),
                      ),
                      SizedBox(height: 16),
                      _DetailRow("technician_label".tr, name),
                      _DetailRow("service_label".tr, jobTitle),
                      _DetailRow("type_label".tr, service),
                      _DetailRow("date_label".tr, '${date.day}/${date.month}/${date.year}'),
                      _DetailRow("time_label".tr, time.format(context)),
                      _DetailRow("total_label".tr, '${total.toStringAsFixed(0)}'+"price_currency".tr),
                    ],
                  ),
                ),
                SizedBox(height: 32),
        
        
                SizedBox(height: 40),
        
                // Action Buttons
                Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.primary_color,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 2,
                        ),
                        onPressed: () {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (_) => MainNavigationScreen(),
                            ),
                            (route) => false,
                          );
                        },
                        child: Text(
                          "back_home".tr,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: AppColor.primary_color, width: 2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        onPressed: () {
                          Get.off(OrdersScreen());
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("booking_saved".tr),
                              backgroundColor: Colors.green,
                            ),
                          );

                        },
                        child: Text(
                          "view_booking".tr,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: AppColor.primary_color,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _DetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 14,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _NextStepItem(String number, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: Colors.blue[700],
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: Colors.blue[700],
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
