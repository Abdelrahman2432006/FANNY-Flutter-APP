import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/message_model.dart';
import '../services/firebase_community_service.dart';
import 'app controller/sharedpref_controller.dart';

class CommunityController extends GetxController {
  static CommunityController get to => Get.find();

  var messages = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;
  var firebaseMessages = <QueryDocumentSnapshot>[].obs;
  final AppController _appController = Get.find<AppController>();

  @override
  void onInit() {
    super.onInit();
    loadFirebaseMessages();
  }

  void loadFirebaseMessages() {
    FirebaseCommunityService.getMessagesStream().listen((snapshot) {
      firebaseMessages.value = snapshot.docs;
      final currentUserId = _appController.getCurrentUserId();
      messages.value = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return {
          'id': doc.id,
          'type': data['type'] ?? 'text',
          'text': data['message'] ?? '',
          'imageUrl': data['imageUrl'],
          'isMe': data['senderId'] == currentUserId,
          'name': data['senderName'] ?? 'Unknown',
          'avatar': 'assets/images/logo.jpg',
          'timestamp': data['timestamp'],
        };
      }).toList();
    });
  }


  Future<void> sendTextMessage(String message) async {
    try {
      final userData = await _appController.getCurrentUserData();
      final currentUserId = _appController.getCurrentUserId();
      final userName = userData?['name'] ?? 'Unknown User';

      await FirebaseCommunityService.sendMessage(
        message: message,
        type: 'text',
        senderId: currentUserId,
        senderName: userName,
      );

    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to send message',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> sendImageMessage(File imageFile) async {
    try {
      isLoading.value = true;

      final userData = await _appController.getCurrentUserData();
      final currentUserId = _appController.getCurrentUserId();
      final userName = userData?['name'] ?? 'Unknown User';

      final imageUrl = await FirebaseCommunityService.uploadImage(imageFile);

      await FirebaseCommunityService.sendMessage(
        message: 'Image',
        type: 'image',
        imageUrl: imageUrl,
        senderId: currentUserId,
        senderName: userName,
      );

      isLoading.value = false;

    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        'Error',
        'Failed to send image',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void markAsRead(String messageId) {
    FirebaseCommunityService.markMessageAsRead(messageId);
  }

  int get unreadCount {
    return messages.where((message) => !(message['isRead'] ?? false)).length;
  }
}
