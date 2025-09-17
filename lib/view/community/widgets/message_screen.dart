import 'dart:io' show File;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'dart:html' as html;
import 'dart:typed_data';
import 'dart:convert';

class MessageBubble extends StatelessWidget {
  final Map<String, dynamic> message;

  const MessageBubble({super.key, required this.message});

  String _formatTimestamp(dynamic timestamp) {
    if (timestamp == null) return '';

    DateTime dateTime;
    if (timestamp is Timestamp) {
      dateTime = timestamp.toDate();
    } else if (timestamp is DateTime) {
      dateTime = timestamp;
    } else {
      return '';
    }

    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return DateFormat('MMM dd, HH:mm').format(dateTime);
    } else if (difference.inHours > 0) {
      return DateFormat('HH:mm').format(dateTime);
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}' + "minutes_ago".tr;
    } else {
      return "just_now".tr;
    }
  }

  Widget _buildWebImage(String imagePath) {
    if (kIsWeb) {
      try {
        final storedImage = html.window.localStorage['image_$imagePath'];
        if (storedImage != null && storedImage.isNotEmpty) {
          print("Found stored image for: $imagePath");
          final bytes = base64Decode(storedImage);
          return Image.memory(
            bytes,
            width: 200,
            height: 200,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              print("Error displaying stored image: $error");
              return _buildImagePlaceholder();
            },
          );
        } else {
          print("No stored image found for: $imagePath");
        }
      } catch (e) {
        print("Error loading web image: $e");
      }
    }
    return _buildImagePlaceholder();
  }

  Widget _buildImagePlaceholder() {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        color: Colors.green[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green[300]!, width: 2),
      ),
      child:  Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image, color: Colors.green, size: 40),
          SizedBox(height: 8),
          Text(
            "image_selected".tr,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          Text(
            "web_preview".tr,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isMe = message["isMe"];
    final String name = message["name"];
    final String avatar = message["avatar"];
    final String type = message["type"];
    final timestamp = message["timestamp"];

    Widget content;

    if (type == "text") {
      content = Text(
        message["text"],
        style: TextStyle(
          color: isMe ? Colors.white : Colors.black87,
          fontSize: 15,
        ),
      );
    } else if (type == "image") {
      final imageUrl = message["imageUrl"] ?? message["path"];
      print("Image URL: $imageUrl"); 

      content = Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.grey[200],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: (imageUrl != null && imageUrl.isNotEmpty)
              ? (imageUrl.startsWith('http') || imageUrl.startsWith('https'))
              ? Image.network(
            imageUrl,
            width: 200,
            height: 200,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                width: 200,
                height: 200,
                color: Colors.grey[300],
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              print("Image load error: $error");
              return Container(
                width: 200,
                height: 200,
                color: Colors.grey[300],
                child:  Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error, color: Colors.red),
                    Text("failed_to_load".tr, style: TextStyle(fontSize: 12)),
                  ],
                ),
              );
            },
          )
              : kIsWeb
              ? _buildWebImage(imageUrl)
              : Image.file(
            File(imageUrl),
            width: 200,
            height: 200,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              print("File image error: $error");
              return Container(
                width: 200,
                height: 200,
                color: Colors.grey[300],
                child:  Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error, color: Colors.red),
                    Text("file_not_found".tr, style: TextStyle(fontSize: 12)),
                  ],
                ),
              );
            },
          )
              : Container(
            width: 200,
            height: 200,
            color: Colors.grey[300],
            child:  Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.image, color: Colors.grey),
                Text("no_image".tr, style: TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ),
      );
    } else if (type == "voice") {
      content =  Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.play_arrow, color: Colors.blue),
          Text( "voice_message".tr),
        ],
      );
    } else {
      content =  Text("unsupported_message-".tr, style: TextStyle(color: Colors.white));
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: Row(
        mainAxisAlignment:
        isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isMe)
            Container(
              margin: const EdgeInsets.only(right: 8),
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.blue[100],
                child: CircleAvatar(
                  radius: 18,
                  backgroundImage: AssetImage(avatar),
                ),
              ),
            ),
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isMe ? Colors.blue[500] : Colors.grey[100],
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(isMe ? 20 : 4),
                  bottomRight: Radius.circular(isMe ? 4 : 20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isMe) ...[
                    Text(
                      name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: Colors.blue[700],
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],
                  content,
                  const SizedBox(height: 6),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _formatTimestamp(timestamp),
                        style: TextStyle(
                          fontSize: 10,
                          color: isMe ? Colors.white70 : Colors.grey[600],
                        ),
                      ),
                      if (isMe) ...[
                        const SizedBox(width: 4),
                        Icon(
                          Icons.done_all,
                          size: 12,
                          color: Colors.white70,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (isMe)
            Container(
              margin: const EdgeInsets.only(left: 8),
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.blue[100],
                child: CircleAvatar(
                  radius: 18,
                  backgroundImage: AssetImage(avatar),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
