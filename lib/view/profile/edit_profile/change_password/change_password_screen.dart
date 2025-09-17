import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import 'done_password/done_password_screen.dart';
import 'widgets/change_password_header.dart';
import 'widgets/change_password_passwordfield.dart';
import 'widgets/change_password_save_button.dart';
import 'widgets/change_password_cancel_button.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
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
            const ChangePasswordHeader(),
            const SizedBox(height: 40),

            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("change_password_label_new_password".tr,
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  ChangePasswordPasswordField(
                    controller: _newPasswordController,
                    obscure: _obscureNew,
                    onToggle: () {
                      setState(() {
                        _obscureNew = !_obscureNew;
                      });
                    },
                  ),
                  const SizedBox(height: 30),

                  Text("change_password_label_confirm_password".tr,
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  ChangePasswordPasswordField(
                    controller: _confirmPasswordController,
                    obscure: _obscureConfirm,
                    onToggle: () {
                      setState(() {
                        _obscureConfirm = !_obscureConfirm;
                      });
                    },
                  ),
                  const SizedBox(height: 50),

                  ChangePasswordSaveButton(
                    onSave: () {
                      if (_formKey.currentState!.validate()) {
                        if (_newPasswordController.text !=
                            _confirmPasswordController.text) {
                          ScaffoldMessenger.of(context).showSnackBar(
                           SnackBar(
                              content: Text("change_password_snackbar_no_match".tr),
                              backgroundColor: Colors.red,
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DonePasswordScreen(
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
                  const ChangePasswordCancelButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
