import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import 'widgets/handyman_contact_header.dart';
import 'widgets/handyman_contact_text_field.dart';
import 'widgets/handyman_contact_password_field.dart';
import 'widgets/handyman_contact_send_button.dart';
import 'handyman_done_contact/handyman_done_contact_screen.dart';

class HandymanContactScreen extends StatefulWidget {
  const HandymanContactScreen({super.key});

  @override
  State<HandymanContactScreen> createState() => _HandymanContactScreenState();
}

class _HandymanContactScreenState extends State<HandymanContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const HandymanContactHeader(),
              const HandymanContactHeader(),
              HandymanContactTextField(label: "contact_label_name".tr, controller: _nameController),
              HandymanContactTextField(label: "contact_label_email".tr, controller: _emailController),
              HandymanContactPasswordField(controller: _passwordController),
              HandymanContactTextField(
                  label: "contact_label_message".tr,
                  controller: _messageController,
                  maxLines: 5),
              const SizedBox(height: 18),
              HandymanContactSendButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // ScaffoldMessenger.of(context).showSnackBar(
                    //   const SnackBar(content: Text("Message Sent!")),
                    // );

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HandymanDoneContactScreen()),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
