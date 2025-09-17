import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import 'handyman_done_password/handyman_done_password_screen.dart';
import 'widgets/handyman_change_password_header.dart';
import 'widgets/handyman_change_password_passwordfield.dart';
import 'widgets/handyman_change_password_save_button.dart';
import 'widgets/handyman_change_password_cancel_button.dart';

class HandymanChangePasswordScreen extends StatefulWidget {
  const HandymanChangePasswordScreen({super.key});

  @override
  State<HandymanChangePasswordScreen> createState() => _HandymanChangePasswordScreenState();
}

class _HandymanChangePasswordScreenState extends State<HandymanChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _obscureNew = true;
  bool _obscureConfirm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const HandymanChangePasswordHeader(),
            const SizedBox(height: 40),

            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text( "handyman_change_password_label_new_password".tr,
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  HandymanChangePasswordPasswordField(
                    controller: _newPasswordController,
                    obscure: _obscureNew,
                    onToggle: () {
                      setState(() {
                        _obscureNew = !_obscureNew;
                      });
                    },
                  ),
                  const SizedBox(height: 30),

                  Text("handyman_change_password_label_confirm_password".tr,
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  HandymanChangePasswordPasswordField(
                    controller: _confirmPasswordController,
                    obscure: _obscureConfirm,
                    onToggle: () {
                      setState(() {
                        _obscureConfirm = !_obscureConfirm;
                      });
                    },
                  ),
                  const SizedBox(height: 50),

                  HandymanChangePasswordSaveButton(
                    onSave: () {
                      if (_formKey.currentState!.validate()) {
                        if (_newPasswordController.text !=
                            _confirmPasswordController.text) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("handyman_change_password_error_passwords_mismatch".tr),
                              backgroundColor: Colors.red,
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => HandymanDonePasswordScreen(
                                newPassword: _newPasswordController.text,
                              ),
                            ),
                          ).then((value) {
                            if (value != null) {
                              Navigator.pop(context, value);
                            }
                          });
                        }
                      }
                    },
                  ),

                  const SizedBox(height: 15),
                  const HandymanChangePasswordCancelButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
