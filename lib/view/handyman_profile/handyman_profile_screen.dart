import 'package:flutter/material.dart';
import 'handyman_edit_profile/handyman_edit_profile_screen.dart';
import 'widgets/handyman_profile_appbar.dart';
import 'widgets/handyman_profile_avatar.dart';
import 'widgets/handyman_profile_fields_container.dart';

class HandymanProfileScreen extends StatefulWidget {
  const HandymanProfileScreen({super.key});

  @override
  State<HandymanProfileScreen> createState() => _HandymanProfileScreenState();
}

class _HandymanProfileScreenState extends State<HandymanProfileScreen> {
  String name = "Anas Elkhamisy";
  String email = "234anas234@gmail.com";
  String location = "Damietta / Egypt";
  String phone = "+20 106 3641 615";
  String profession = "Carpenter"; // New profession field
  String password = "AnasPassword"; // Initial password string

  void _updateProfile() async {
    final updatedData = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => HandymanEditProfileScreen(
          name: name,
          email: email,
          location: location,
          phone: phone,
          profession: profession,
          password: password,
        ),
      ),
    );

    if (updatedData != null) {
      setState(() {
        name = updatedData["name"];
        email = updatedData["email"];
        location = updatedData["location"];
        phone = updatedData["phone"];
        profession = updatedData["profession"];
        if (updatedData.containsKey("password")) {
          password = updatedData["password"];
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF29496E),
      appBar: HandymanProfileAppBar(onEdit: _updateProfile),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const HandymanProfileAvatar(),
            const SizedBox(height: 30),
            HandymanProfileFieldsContainer(
              name: name,
              email: email,
              password: password,
              location: location,
              phone: phone,
              profession: profession,
            ),
          ],
        ),
      ),
    );
  }
}