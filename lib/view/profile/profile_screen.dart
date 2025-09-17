import 'package:flutter/material.dart';
import 'edit_profile/edit_profile_screen.dart';
import 'widgets/profile_appbar.dart';
import 'widgets/profile_avatar.dart';
import 'widgets/profile_fields_container.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String name = "Anas Elkhamisy";
  String email = "234anas234@gmail.com";
  String location = "Damietta / Egypt";
  String phone = "+20 106 3641 615";
  String password = "AnasPassword"; // Initial password string

  void _updateProfile() async {
    final updatedData = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfileScreen(
          name: name,
          email: email,
          location: location,
          phone: phone,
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
      appBar: ProfileAppBar(onEdit: _updateProfile),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const ProfileAvatar(),
            const SizedBox(height: 30),
            ProfileFieldsContainer(
              name: name,
              email: email,
              password: password,
              location: location,
              phone: phone,
            ),
          ],
        ),
      ),
    );
  }
}
