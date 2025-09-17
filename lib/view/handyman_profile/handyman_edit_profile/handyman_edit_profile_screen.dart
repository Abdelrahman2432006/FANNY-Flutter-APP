import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import 'handyman_done-edit_profile/handyman_done_edit_profile_screen.dart';
import 'handyman_change_password/handyman_change_password_screen.dart';
import 'widgets/handyman_edit_appbar.dart';
import 'widgets/handyman_edit_header.dart';
import 'widgets/handyman_edit_field.dart';
import 'widgets/handyman_edit_change_password_button.dart';
import 'widgets/handyman_edit_save_button.dart';

class HandymanEditProfileScreen extends StatefulWidget {
  final String name;
  final String email;
  final String location;
  final String phone;
  final String profession;
  final String password;

  const HandymanEditProfileScreen({
    super.key,
    required this.name,
    required this.email,
    required this.location,
    required this.phone,
    required this.profession,
    required this.password,
  });

  @override
  State<HandymanEditProfileScreen> createState() => _HandymanEditProfileScreenState();
}

class _HandymanEditProfileScreenState extends State<HandymanEditProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _locationController;
  late TextEditingController _phoneController;
  late String _selectedProfession;
  String? _newPassword;

  final _formKey = GlobalKey<FormState>();

  final List<String> professions = [
    "Carpenter",
    "Electrician",
    "Plumber",
    "Painter",
    "AC Technician",
    "Other",
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.name);
    _emailController = TextEditingController(text: widget.email);
    _locationController = TextEditingController(text: widget.location);
    _phoneController = TextEditingController(text: widget.phone);
    _selectedProfession = widget.profession;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF29496E),
      appBar: const HandymanEditAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const HandymanEditHeader(),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    HandymanEditField(label: "handyman_edit_profile_label_name".tr, controller: _nameController),
                    HandymanEditField(label: "handyman_edit_profile_label_email".tr, controller: _emailController),
                    HandymanEditField(label:"handyman_edit_profile_label_location".tr, controller: _locationController),
                    HandymanEditField(label: "handyman_edit_profile_label_phone".tr, controller: _phoneController),
                    // New Profession Dropdown Field
                    _buildProfessionDropdown(),
                    const SizedBox(height: 15),
                    HandymanEditChangePasswordButton(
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
              HandymanEditSaveButton(
                onSave: () {
                  if (_formKey.currentState!.validate()) {
                    final updatedData = {
                      "name": _nameController.text,
                      "email": _emailController.text,
                      "location": _locationController.text,
                      "phone": _phoneController.text,
                      "profession": _selectedProfession,
                      "password": _newPassword ?? widget.password,
                    };

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => HandymanDoneEditProfileScreen(updatedData: updatedData),
                      ),
                    ).then((value) {
                      if (value != null) {
                        Navigator.pop(context, value);
                      }
                    });
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfessionDropdown() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "handyman_edit_profile_label_profession".tr,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF29496E),
            ),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _selectedProfession,
            icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF29496E)),
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey[200],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return  "handyman_edit_profile_error_select_profession".tr;
              }
              return null;
            },
            items: professions.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (val) {
              setState(() => _selectedProfession = val!);
            },
          ),
        ],
      ),
    );
  }
}