import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import 'done-edit_profile/done_edit_profile_screen.dart';
import 'change_password/change_password_screen.dart';
import 'widgets/edit_appbar.dart';
import 'widgets/edit_header.dart';
import 'widgets/edit_field.dart';
import 'widgets/edit_change_password_button.dart';
import 'widgets/edit_save_button.dart';

class EditProfileScreen extends StatefulWidget {
  final String name;
  final String email;
  final String location;
  final String phone;
  final String password;

  const EditProfileScreen({
    super.key,
    required this.name,
    required this.email,
    required this.location,
    required this.phone,
    required this.password,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _locationController;
  late TextEditingController _phoneController;
  String? _newPassword;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.name);
    _emailController = TextEditingController(text: widget.email);
    _locationController = TextEditingController(text: widget.location);
    _phoneController = TextEditingController(text: widget.phone);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF29496E),
      appBar: const EditAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const EditHeader(),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  EditField(label: "edit_label_name".tr, controller: _nameController),
                  EditField(label: "edit_label_email".tr, controller: _emailController),
                  EditField(label: "edit_label_location".tr, controller: _locationController),
                  EditField(label: "edit_label_phone_number".tr, controller: _phoneController),
                  const SizedBox(height: 15),
                  EditChangePasswordButton(
                    onPasswordChanged: (newPassword) {
                      setState(() {
                        _newPassword = newPassword;
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            EditSaveButton(
              onSave: () {
                final updatedData = {
                  "name": _nameController.text,
                  "email": _emailController.text,
                  "location": _locationController.text,
                  "phone": _phoneController.text,
                  "password": _newPassword ?? widget.password,
                };

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        DoneEditProfileScreen(updatedData: updatedData),
                  ),
                ).then((value) {
                  if (value != null) {
                    Navigator.pop(context, value);
                  }
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
