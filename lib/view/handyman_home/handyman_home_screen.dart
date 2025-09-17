//handyman_home_screen,dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'widgets/handyman_home_drawer.dart';
import 'handyman_confirm_booking/handyman_confirm_booking_screen.dart';

class JobRequest {
  final String name;
  final String problem;
  final String price;
  final String reservation;
  final String location;
  final String imagePath;

  JobRequest({
    required this.name,
    required this.problem,
    required this.price,
    required this.reservation,
    required this.location,
    required this.imagePath,
  });
}

final List<JobRequest> dummyJobs = [
  JobRequest(
    name: "Ahmed Mohamed",
    problem: "I need to fix my door",
    price: "100 EGP",
    reservation: "Monday at 2:00 pm",
    location: "Cairo, Egypt",
    imagePath: "assets/images/image_home/Ellipse 124.png",
  ),
  JobRequest(
    name: "Anas Mohamed",
    problem: "My problem:",
    price: "90 EGP",
    reservation: "Saturday at 2:00 pm",
    location: "Cairo, Egypt",
    imagePath: "assets/images/image_home/Ellipse 124.png",
  ),
  JobRequest(
    name: "Hesham Kamal",
    problem: "My problem:",
    price: "75 EGP",
    reservation: "Saturday at 12:00 pm",
    location: "Cairo, Egypt",
    imagePath: "assets/images/image_home/Ellipse 124.png",
  ),
];

class HandymanHomeScreen extends StatefulWidget {
  const HandymanHomeScreen({super.key});

  @override
  State<HandymanHomeScreen> createState() => _HandymanHomeScreenState();
}

class _HandymanHomeScreenState extends State<HandymanHomeScreen> {
  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xff29496E);

    return Scaffold(
      backgroundColor: Colors.white,
      drawer: const HandymanHomeDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Center(
              child: Image.asset(
                "assets/images/image_home/logo.jpg",
                height: 150,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 10),
            // Pass the job data to the card builder
            ...dummyJobs.map((job) => _buildJobCard(job)).toList(),
            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  Widget _buildJobCard(JobRequest job) {
    const Color primaryColor = Color(0xff29496E);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 35,
                backgroundColor: primaryColor,
                backgroundImage: AssetImage(job.imagePath),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "handyman_home_job_name".tr + " ${job.name}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "handyman_home_job_problem".tr + " ${job.problem}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "handyman_home_job_price".tr,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          job.price,
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "handyman_home_job_reservation".tr + " ${job.reservation}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "handyman_home_job_location".tr + "${job.location}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Get.to(() => const HandymanConfirmBookingScreen());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: Text(
                    "handyman_home_button_yes".tr,
                    style: TextStyle(color: primaryColor, fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child:  Text(
                    "handyman_home_button_no".tr,
                    style: TextStyle(color: primaryColor, fontSize: 18),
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