import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import 'handyman_profile_field.dart';

class HandymanProfileFieldsContainer extends StatelessWidget {
  final String name;
  final String email;
  final String password;
  final String location;
  final String phone;
  final String profession;

  const HandymanProfileFieldsContainer({
    super.key,
    required this.name,
    required this.email,
    required this.password,
    required this.location,
    required this.phone,
    required this.profession,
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
          HandymanProfileField(label: "handyman_profile_my_name".tr, value: name),
          HandymanProfileField(label: "handyman_profile_email".tr, value: email),
          HandymanProfileField(label: "handyman_profile_password".tr, value: "*" * password.length),
          HandymanProfileField(label: "handyman_profile_location".tr, value: location),
          HandymanProfileField(label: "handyman_profile_phone_number".tr, value: phone),
          HandymanProfileField(label: "handyman_profile_profession".tr, value: profession),
        ],
      ),
    );
  }
}
