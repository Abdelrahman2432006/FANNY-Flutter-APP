import 'package:flutter/material.dart';
import 'widgets/handyman_logout_header.dart';
import 'widgets/handyman_logout_message.dart';
import 'widgets/handyman_logout_yes_button.dart';
import 'widgets/handyman_logout_no_button.dart';

class HandymanLogoutScreen extends StatelessWidget {
  const HandymanLogoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title:HandymanLogoutHeader(),
        centerTitle: true,
        leading: Icon(null),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: const [
              //LogoutTitle(),
              SizedBox(height: 25),
              HandymanLogoutMessage(),
              SizedBox(height: 30),
              HandymanLogoutYesButton(),
              SizedBox(height: 15),
              HandymanLogoutNoButton(),
            ],
          ),
        ),
      ),
    );
  }
}
