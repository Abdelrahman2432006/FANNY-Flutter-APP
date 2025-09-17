import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'widgets/signup_logo.dart';
import 'widgets/signup_email_field.dart';
import 'widgets/signup_name_field.dart';
import 'widgets/signup_password_field.dart';
import 'widgets/signup_location_field.dart';
import 'widgets/signup_button.dart';
import 'widgets/signup_login_redirect.dart';
import 'widgets/signup_social_login_row.dart';
import '../../controllers/signup controller/signup_controller.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  late SignupController _signupCtrl;

  @override
  void initState() {
    super.initState();
    _signupCtrl = Get.put(SignupController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 25),
              const LogoWidget(),
              EmailField(controller: _signupCtrl.emailController),
              const SizedBox(height: 10),
              NameField(controller: _signupCtrl.nameController),
              const SizedBox(height: 10),
              PasswordField(
                  controller: _signupCtrl.passwordController,
                  obscure: _signupCtrl.obscure),
              const SizedBox(height: 10),
              LocationField(controller: _signupCtrl.locationController),
              const SizedBox(height: 20),
              SignUpButton(formKey: _formKey),
              const SizedBox(height: 10),
              const LoginRedirect(),
              const SizedBox(height: 20),
              Center(
                  child: Text("signup_or_connect".tr,
                      style: TextStyle(fontWeight: FontWeight.bold))),
              const SizedBox(height: 20),
              const SocialLoginRow(),
            ],
          ),
        ),
      ),
    );
  }
}
