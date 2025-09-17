import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:get/get.dart';

class FirebaseCommunityService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final FirebaseStorage _storage = FirebaseStorage.instance;

  static Future<String> uploadImage(File imageFile) async {
    try {
      Get.snackbar(
        'Processing',
        'Processing image...',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue,
        colorText: Colors.white,
        duration:  Duration(seconds: 1),
      );

      await Future.delayed( Duration(milliseconds: 500));

      Get.snackbar(
        'Success',
        'Image added successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration:  Duration(seconds: 1),
      );

      return imageFile.path;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to process image: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return '';
    }
  }

  static Future<void> sendMessage({
    required String message,
    required String type,
    String? imageUrl,
    required String senderId,
    required String senderName,
  }) async {
    try {
      await _firestore.collection('community_messages').add({
        'message': message,
        'type': type,
        'imageUrl': imageUrl,
        'senderId': senderId,
        'senderName': senderName,
        'timestamp': FieldValue.serverTimestamp(),
        'isRead': false,
      });
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to send message: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      throw e;
    }
  }

  static Stream<QuerySnapshot> getMessagesStream() {
    return _firestore
        .collection('community_messages')
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  static Future<void> markMessageAsRead(String messageId) async {
    try {
      await _firestore.collection('community_messages').doc(messageId).update({
        'isRead': true,
      });
    } catch (e) {
      print('Error marking message as read: $e');
    }
  }
}
