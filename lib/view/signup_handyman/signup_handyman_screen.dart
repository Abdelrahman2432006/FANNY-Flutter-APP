import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'widgets/signup_handyman_logo.dart';
import 'widgets/signup_handyman_section_title.dart';
import 'widgets/signup_handyman_text_field.dart';
import 'widgets/signup_handyman_dropdown.dart';
import 'widgets/signup_handyman_upload_box.dart';
import 'widgets/signup_handyman_password_field.dart';
import 'widgets/signup_handyman_button.dart';
import '../../controllers/signup controller/handyman_signup_controller.dart';

class SignUpHandymanScreen extends StatefulWidget {
  const SignUpHandymanScreen({super.key});

  @override
  State<SignUpHandymanScreen> createState() => _SignUpHandymanScreenState();
}

class _SignUpHandymanScreenState extends State<SignUpHandymanScreen> {
  final _formKey = GlobalKey<FormState>();
  late HandymanSignupController _handymanSignupCtrl; 

  bool _isPortfolioUploaded = false;
  bool _isIdFrontUploaded = false;
  bool _isIdBackUploaded = false;

  @override
  void initState() {
    super.initState();
    _handymanSignupCtrl = Get.put(HandymanSignupController());
  }

  Future<void> _getLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar("signup_handyman_error_snackbar".tr, "signup_handyman_enable_location_snackbar".tr);
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Get.snackbar("signup_handyman_error_snackbar".tr, "signup_handyman_location_permission_snackbar".tr);
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        Get.snackbar(
          "signup_handyman_error_snackbar".tr,
          "signup_handyman_location_permission_denied_snackbar".tr,
        );
        return;
      }

      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      List<Placemark> placemarks =
          await placemarkFromCoordinates(pos.latitude, pos.longitude);

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        _handymanSignupCtrl.locationController.text =
            "${place.street}, ${place.locality}, ${place.country}";
      } else {
        _handymanSignupCtrl.locationController.text = "${pos.latitude}, ${pos.longitude}";
      }
    } catch (e) {
      Get.snackbar("signup_handyman_error_snackbar".tr, e.toString());
    }
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: const TextStyle(color: Color(0xff29496E), fontSize: 14),
      ),
    );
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SignupHandymanLogo(),
              const SizedBox(height: 10),
              SignupHandymanSectionTitle(title: "signup_handyman_personal_info".tr),
              const SizedBox(height: 20),

              // Full Name
              _buildLabel("signup_handyman_fullname_label".tr),
              SignupHandymanTextField(
                controller: _handymanSignupCtrl.fullNameController,
                hint: "signup_handyman_fullname_hint".tr,
                icon: Icons.person,
                validator: (value) {
                  if (value == null || value.length < 3) {
                    return "signup_handyman_fullname_error".tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Phone
              _buildLabel("signup_handyman_phone_label".tr),
              SignupHandymanTextField(
                controller: _handymanSignupCtrl.phoneController,
                hint: "signup_handyman_phone_hint".tr,
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "signup_handyman_phone_empty".tr;
                  }
                  if (!value.startsWith('+20') &&
                      !RegExp(r'^(01[0-2]|015)\d{8}$').hasMatch(value)) {
                    return "signup_handyman_phone_invalid".tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Email
              _buildLabel("signup_handyman_email_label".tr),
              SignupHandymanTextField(
                controller: _handymanSignupCtrl.emailController,
                hint: "signup_handyman_email_hint".tr,
                icon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "signup_handyman_email_empty".tr;
                  }
                  if (!value.contains('@') || !value.contains('.com')) {
                    return "signup_handyman_email_invalid".tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Location
              _buildLabel("signup_handyman_location_label".tr),
              TextFormField(
                controller: _handymanSignupCtrl.locationController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "signup_handyman_location_empty".tr;
                  }
                  return null;
                },
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.location_on,
                      color: Color(0xff29496E)),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.my_location),
                    onPressed: _getLocation,
                    color: const Color(0xff29496E),
                  ),
                  hintText: "signup_handyman_location_hint".tr,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: const BorderSide(color: Color(0xff29496E)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide:
                        const BorderSide(color: Color(0xff29496E), width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // Profession
              _buildLabel("signup_handyman_profession_label".tr),
              Obx(() => SignupHandymanDropdown(
                    items: _handymanSignupCtrl.professions,
                    value: _handymanSignupCtrl.selectedProfession.value,
                    onChanged: (val) {
                      _handymanSignupCtrl.selectedProfession.value = val!;
                    },
                  )),
              const SizedBox(height: 15),

              // Experience
              _buildLabel("signup_handyman_experience_label".tr),
              SignupHandymanTextField(
                controller: _handymanSignupCtrl.experienceController,
                hint: "signup_handyman_experience_hint".tr,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || int.tryParse(value) == null) {
                    return "signup_handyman_experience_error".tr;
                  }
                  if (int.parse(value) <= 0) {
                    return "signup_handyman_experience_invalid".tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Bio
              _buildLabel("signup_handyman_bio_label".tr),              SignupHandymanTextField(
                controller: _handymanSignupCtrl.bioController,
                hint: "signup_handyman_bio_hint".tr,                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "signup_handyman_bio_empty".tr;
                  }
                  if (value.length < 10) {
                    return "signup_handyman_bio_short".tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Upload Portfolio
              _buildLabel("signup_handyman_upload_portfolio_label".tr),              SignupHandymanUploadBox(
                title: "signup_handyman_click_to_upload".tr,
                isUploaded: _isPortfolioUploaded,
                onTap: () {
                  setState(() => _isPortfolioUploaded = true);
                  Get.snackbar("Portfolio uploaded successfully.", "Uploaded done");
                },
              ),
              const SizedBox(height: 18),

              // Verification Section
              SignupHandymanSectionTitle(title: "signup_handyman_verification_section".tr),
              const SizedBox(height: 18),

              _buildLabel("signup_handyman_national_id_label".tr),
              SignupHandymanTextField(
                controller: _handymanSignupCtrl.nationalIdController,
                hint: "signup_handyman_national_id_hint".tr,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "signup_handyman_national_id_empty".tr;
                  }
                  if (value.length != 14) {
                    return "signup_handyman_national_id_invalid".tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),

              _buildLabel("signup_handyman_upload_id_front".tr),              SignupHandymanUploadBox(
                title: "signup_handyman_click_to_upload".tr,
                isUploaded: _isIdFrontUploaded,
                onTap: () {
                  setState(() => _isIdFrontUploaded = true);
                  Get.snackbar("signup_handyman_upload_id_front_success".tr, "signup_handyman_portfolio_uploaded_message".tr);
                },
              ),
              const SizedBox(height: 15),

              _buildLabel("signup_handyman_upload_id_back".tr),
              SignupHandymanUploadBox(
                title: "signup_handyman_click_to_upload".tr,
                isUploaded: _isIdBackUploaded,
                onTap: () {
                  setState(() => _isIdBackUploaded = true);
                  Get.snackbar("signup_handyman_upload_id_back_success".tr, "signup_handyman_portfolio_uploaded_message".tr);
                },
              ),
              const SizedBox(height: 15),

              _buildLabel( "signup_handyman_upload_license".tr),
              SignupHandymanUploadBox(
                title: "signup_handyman_click_to_upload".tr,
                isUploaded: false,
                onTap: () {
                  Get.snackbar("signup_handyman_upload_license_success".tr, "signup_handyman_portfolio_uploaded_message".tr);
                },
              ),
              const SizedBox(height: 18),

              // Account Section
              SignupHandymanSectionTitle(title: "signup_handyman_account_section".tr),
              const SizedBox(height: 18),

              _buildLabel("signup_handyman_username_label".tr),
              SignupHandymanTextField(
                controller: _handymanSignupCtrl.usernameController,
                hint: "signup_handyman_username_hint".tr,
                icon: Icons.person,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "signup_handyman_username_empty".tr;
                  }
                  if (value.length < 3) {
                    return "signup_handyman_username_short".tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Password
              _buildLabel("signup_handyman_password_label".tr),
              Obx(() => SignupHandymanPasswordField(
                    controller: _handymanSignupCtrl.passwordController,
                    isVisible: _handymanSignupCtrl.isPasswordVisible.value,
                    onToggle: () {
                      _handymanSignupCtrl.isPasswordVisible.value =
                          !_handymanSignupCtrl.isPasswordVisible.value;
                    },
                  )),
              const SizedBox(height: 30),

              // Sign Up Button
              SignupHandymanButton(
                formKey: _formKey,
                isPortfolioUploaded: _isPortfolioUploaded,
                isIdFrontUploaded: _isIdFrontUploaded,
                isIdBackUploaded: _isIdBackUploaded,
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}