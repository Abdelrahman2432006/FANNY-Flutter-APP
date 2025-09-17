import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:get/get.dart';
import 'dart:html' as html;
import 'dart:typed_data';
import 'dart:convert';

class MessageInput extends StatefulWidget {
  final TextEditingController controller;
  final Function(String) onSendText;
  final Function(String) onSendImage;
  final Function(String) onSendVoice;

  const MessageInput({
    super.key,
    required this.controller,
    required this.onSendText,
    required this.onSendImage,
    required this.onSendVoice,
  });

  @override
  State<MessageInput> createState() => _MessageInputState();
}

class _MessageInputState extends State<MessageInput> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    try {
      if (kIsWeb) {
        if (source == ImageSource.camera) {
          Get.snackbar(
            "not_supported_title".tr,
            "not_supported_message".tr,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.orange,
            colorText: Colors.white,
          );
          return;
        }
      } else {
        if (source == ImageSource.camera) {
          final cameraStatus = await Permission.camera.request();
          if (!cameraStatus.isGranted) {
            Get.snackbar(
              "permission_required_title".tr,
              "camera_permission_message".tr,
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.red,
              colorText: Colors.white,
            );
            return;
          }
        } else {
          final storageStatus = await Permission.storage.request();
          if (!storageStatus.isGranted) {
            Get.snackbar(
              "permission_required_title".tr,
              "storage_permission_message".tr,
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.red,
              colorText: Colors.white,
            );
            return;
          }
        }
      }

      final picked = await _picker.pickImage(source: source);
      if (picked != null) {
        if (kIsWeb) {
          try {
            final bytes = await picked.readAsBytes();
            final base64String = base64Encode(bytes);
            html.window.localStorage['image_${picked.path}'] = base64String;
            print("Image saved to localStorage: ${picked.path}");
            print("Image size: ${bytes.length} bytes");
            print("Base64 length: ${base64String.length}");
          } catch (e) {
            print("Error saving image to localStorage: $e");
          }
        }
        widget.onSendImage(picked.path);
      }
    } catch (e) {
      Get.snackbar(
        "error_title".tr,
        "pick_image_failed".tr + '${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        color: Colors.white,
        child: Row(
          children: [
            IconButton(
              onPressed: () => _pickImage(ImageSource.gallery),
              icon: const Icon(Icons.image, color: Colors.blueAccent),
              tooltip: kIsWeb ? "tooltip_select_image_web".tr : "tooltip_gallery".tr,
            ),
            IconButton(
              onPressed: () => _pickImage(ImageSource.camera),
              icon: Icon(
                Icons.camera_alt,
                color: kIsWeb ? Colors.grey : Colors.blueAccent,
              ),
              tooltip: kIsWeb ? "tooltip_camera_web".tr :  "tooltip_camera".tr,
            ),
            Expanded(
              child: TextField(
                controller: widget.controller,
                decoration: InputDecoration(
                  hintText:"hint_type_message".tr,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onSubmitted: widget.onSendText,
              ),
            ),
            IconButton(
              onPressed: () => widget.onSendText(widget.controller.text),
              icon: const Icon(Icons.send, color: Colors.blueAccent),
            ),
            IconButton(
              onPressed: () {
                if (kIsWeb) {
                  ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(
                      content: Text("voice_not_supported".tr),
                      duration: Duration(seconds: 1),
                    ),
                  );
                }
              },
              icon: const Icon(Icons.mic, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
