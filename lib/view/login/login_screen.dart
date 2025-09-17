import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fani_project/view/login_handyman/login_handyman_screen.dart';
import '../Main_navigation_screen.dart';
import '../signup/signup_screen.dart';
import '../../main.dart';
import 'widgets/login_logo.dart';
import 'widgets/login_email_field.dart';
import 'widgets/login_password_field.dart';
import 'widgets/login_button.dart';
import 'widgets/login_signup_text.dart';
import 'widgets/login_social_buttons.dart';
import '../../controllers/signin controller/login_controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  late LoginController _loginCtrl;

  @override
  void initState() {
    super.initState();
    _loginCtrl = Get.put(LoginController());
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
              const LoginLogo(),
              const SizedBox(height: 15),
              LoginEmailField(
                controller: _loginCtrl.emailController,
              ),
              const SizedBox(height: 15),
              LoginPasswordField(
                controller: _loginCtrl.passwordController,
                obscure: _loginCtrl.obscure,
              ),
              const SizedBox(height: 20),
              LoginButton(
                formKey: _formKey,
                onSuccess: () => Get.offAll(() => const MainNavigationScreen()),
              ),
              const SizedBox(height: 10),
              LoginSignUpText(onSignUp: () => Get.to(() => SignUpPage()), onHandymanSignIn: () => Get.to(() => const LoginHandymanScreen())),
              const SizedBox(height: 20),
              Center(child: Text( "login_or_connect".tr)),
              const SizedBox(height: 20),
              const LoginSocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}