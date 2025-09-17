import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'widgets/contact_header.dart';
import 'widgets/contact_text_field.dart';
import 'widgets/contact_password_field.dart';
import 'widgets/contact_send_button.dart';
import 'done_contact/done_contact_screen.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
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
              const ContactHeader(),
              ContactTextField(label: "contact_label_name".tr, controller: _nameController),
              ContactTextField(label:  "contact_label_email".tr, controller: _emailController),
              ContactPasswordField(controller: _passwordController),
              ContactTextField(
                  label: "contact_label_message".tr,
                  controller: _messageController,
                  maxLines: 5),
              const SizedBox(height: 18),
              ContactSendButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // ScaffoldMessenger.of(context).showSnackBar(
                    //   const SnackBar(content: Text("Message Sent!")),
                    // );

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const DoneContactScreen()),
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
