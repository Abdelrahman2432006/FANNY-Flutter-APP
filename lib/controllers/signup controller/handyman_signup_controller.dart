import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HandymanSignupController extends GetxController {
  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final locationController = TextEditingController();
  final experienceController = TextEditingController();
  final bioController = TextEditingController();
  final nationalIdController = TextEditingController();
  final passwordController = TextEditingController();
  final usernameController = TextEditingController();

  late RxString selectedProfession = "signup_handyman_profession_carpenter".tr.obs;
  final RxBool isPasswordVisible = false.obs;

  final List<String> professions = [
    "signup_handyman_profession_carpenter".tr,
    "signup_handyman_profession_electrician".tr,
    "signup_handyman_profession_plumber".tr,
    "signup_handyman_profession_painter".tr,
    "signup_handyman_profession_ac".tr,
    "signup_handyman_profession_other".tr,
  ];

  @override
  void onClose() {
    fullNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    locationController.dispose();
    experienceController.dispose();
    bioController.dispose();
    nationalIdController.dispose();
    passwordController.dispose();
    usernameController.dispose();
    super.onClose();
  }
}