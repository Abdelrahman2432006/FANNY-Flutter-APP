import 'dart:io';
import 'package:fani_project/core/style/colors.dart';
import 'package:fani_project/view/community/widgets/message_screen.dart';
import 'package:fani_project/controllers/community_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'widgets/chat_appbar.dart';
import 'widgets/message_input.dart';

class Community extends StatefulWidget {
  const Community({super.key});

  @override
  State<Community> createState() => _CommunityState();
}

class _CommunityState extends State<Community> {
  final TextEditingController _controller = TextEditingController();
  final CommunityController _communityController = Get.find<CommunityController>();

  void _sendTextMessage(String text) {
    if (text.trim().isEmpty) return;
    _communityController.sendTextMessage(text.trim());
    _controller.clear();
  }

  void _sendImageMessage(String path) {
    final imageFile = File(path);
    _communityController.sendImageMessage(imageFile);
  }

  void _sendVoiceMessage(String path) {
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary_color,
      appBar: const ChatAppBar(),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (_communityController.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              return ListView.builder(
                reverse: true,
                padding: const EdgeInsets.all(10),
                itemCount: _communityController.messages.length,
                itemBuilder: (context, index) {
                  final msg = _communityController.messages[index];
                  return MessageBubble(message: msg);
                },
              );
            }),
          ),
          MessageInput(
            controller: _controller,
            onSendText: _sendTextMessage,
            onSendImage: _sendImageMessage,
            onSendVoice: _sendVoiceMessage,
          ),
        ],
      ),
    );
  }
}
