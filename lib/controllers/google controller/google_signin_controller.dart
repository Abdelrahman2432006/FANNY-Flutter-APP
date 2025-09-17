import 'package:get/Get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart';

class GoogleSignInController extends GetxController {
  late final GoogleSignIn _googleSignIn;

  @override
  void onInit() {
    super.onInit();
    if (kIsWeb) {
      _googleSignIn = GoogleSignIn(
        clientId: '187700760285-mn8g58g6p94mmb21c9so6a4tgeok8nfc.apps.googleusercontent.com',
        scopes: ['email'],
      );
    } else {
      _googleSignIn = GoogleSignIn(scopes: ['email']);
    }
  }

  Future<OAuthCredential?> signIn() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null; 

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      return GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
    } catch (e) {
      print('Google Sign-In error: $e');
      return null;
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
  }
}