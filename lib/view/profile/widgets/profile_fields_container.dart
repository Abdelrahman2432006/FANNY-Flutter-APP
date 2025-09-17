import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import 'profile_field.dart';

class ProfileFieldsContainer extends StatelessWidget {
  final String name;
  final String email;
  final String password;
  final String location;
  final String phone;

  const ProfileFieldsContainer({
    super.key,
    required this.name,
    required this.email,
    required this.password,
    required this.location,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          ProfileField(label: "profile_label_my_name".tr, value: name),
          ProfileField(label: "profile_label_email".tr, value: email),
          ProfileField(label: "profile_label_password".tr, value: "profile_password_hint".tr),
          ProfileField(label: "profile_label_location".tr, value: location),
          ProfileField(label:  "profile_label_phone_number".tr, value: phone),
        ],
      ),
    );
  }
}
