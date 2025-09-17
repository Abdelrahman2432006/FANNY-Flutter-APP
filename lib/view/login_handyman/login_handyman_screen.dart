import 'package:flutter/material.dart';
import '../Main_handyman_navigtion_screen.dart';
import '../signup_handyman/signup_handyman_screen.dart';
import 'widgets/login_handyman_logo.dart';
import 'widgets/login_handyman_title.dart';
import 'widgets/login_handyman_email_field.dart';
import 'widgets/login_handyman_password_field.dart';
import 'widgets/login_handyman_button.dart';
import 'widgets/login_handyman_signup_text.dart';
import 'widgets/login_handyman_social.dart';
import '../../controllers/signin controller/handyman_login_controller.dart';
import 'package:get/get.dart';
import '../login/login_screen.dart';


class LoginHandymanScreen extends StatefulWidget {
  const LoginHandymanScreen({super.key});

  @override
  State<LoginHandymanScreen> createState() => _LoginHandymanScreenState();
}

class _LoginHandymanScreenState extends State<LoginHandymanScreen> {
  final _formKey = GlobalKey<FormState>();
  late HandymanLoginController _handymanLoginCtrl; 

  @override
  void initState() {
    super.initState();
    _handymanLoginCtrl = Get.put(HandymanLoginController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xff29496E)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const LoginHandymanLogo(),
              const SizedBox(height: 20),
              const LoginHandymanTitle(),
              const SizedBox(height: 30),

              Text("login_handyman_email_label".tr, style: TextStyle(fontSize: 18)),
              const SizedBox(height: 15),
              LoginHandymanEmailField(controller: _handymanLoginCtrl.emailController),

              const SizedBox(height: 20),
              Text("login_handyman_password_label".tr, style: TextStyle(fontSize: 18)),
              const SizedBox(height: 15),
              LoginHandymanPasswordField(
                controller: _handymanLoginCtrl.passwordController,
                obscure: _handymanLoginCtrl.obscure,
              ),

              const SizedBox(height: 20),
              LoginHandymanButton(formKey: _formKey,
                onSuccess:() => Get.offAll(() => const MainHandymanNavigationScreen()),
              ),

              const SizedBox(height: 10),
              LoginHandymanSignupText(
                onSignUp: () => Get.to(() => const SignUpHandymanScreen()),
                onUserSignIn: () => Get.offAll(() =>  LoginPage())
              ),

              const SizedBox(height: 18),
              Center(child: Text("login_handyman_or_connect".tr)),

              const SizedBox(height: 20),
              const LoginHandymanSocial(),
            ],
          ),
        ),
      ),
    );
  }
}