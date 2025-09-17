import 'package:flutter/material.dart';
import 'widgets/logout_header.dart';
import 'widgets/logout_message.dart';
import 'widgets/logout_yes_button.dart';
import 'widgets/logout_no_button.dart';

class LogoutScreen extends StatelessWidget {
  const LogoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title:LogoutHeader(),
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
              LogoutMessage(),
              SizedBox(height: 30),
              LogoutYesButton(),
              SizedBox(height: 15),
              LogoutNoButton(),
            ],
          ),
        ),
      ),
    );
  }
}
