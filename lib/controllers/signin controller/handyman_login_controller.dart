import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HandymanLoginController extends GetxController {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  var obscure = true.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeControllers();
  }

  void _initializeControllers() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void resetControllers() {
    onClose(); 
    _initializeControllers(); 
  }
}