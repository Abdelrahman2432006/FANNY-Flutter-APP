import 'package:get/Get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/handyman_model.dart';
import '../../models/user_model.dart';
import '../../core/services/firebase_auth_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../app controller/sharedpref_controller.dart';
import '../google controller/google_signin_controller.dart'; 


class AuthController extends GetxController {
  final FirebaseAuthService _authService = FirebaseAuthService();
  final GoogleSignInController _googleCtrl = Get.put(GoogleSignInController()); // Inject here

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<bool> signUpUser({
    required String email,
    required String name,
    required String password,
    required String location,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      UserCredential cred = await _authService.signUp(email, password);
      await _authService.createUserDocument(cred.user!.uid, {
        'name': name,
        'email': email,
        'location': location,
        'address': location,
      });
      return true;
    } on FirebaseAuthException catch (e) {
      errorMessage.value = e.message ?? 'Signup failed';
      return false;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<bool> signInUser(String email, String password) async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      UserCredential cred = await _authService.signIn(email, password);
      bool isUser = await _authService.isUserAccount(cred.user!.uid);
      if (!isUser) {
        throw Exception(
            'This account is not registered as a user. Try signing up first or use handyman login.');
      }
      
      _handleSuccessfulLogin(cred.user!.uid, true); // true means user
      
      return true;
    } on FirebaseAuthException catch (e) {
      errorMessage.value = e.message ?? 'Login failed';
      return false;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> signUpHandyman({
    required String fullName,
    required String phone,
    required String email,
    required String location,
    required String profession,
    required int experience,
    required String bio,
    required String nationalId,
    required String username,
    required String password,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      UserCredential cred = await _authService.signUp(email, password);
      await _authService.createHandymanDocument(cred.user!.uid, {
        'name': fullName,
        'jobTitle': profession,
        'rate': 0,
        'imagePath': '',
        'phone': phone,
        'email': email,
        'location': location,
        'experience': experience,
        'bio': bio,
        'nationalId': nationalId,
        'username': username,
      });
      return true;
    } on FirebaseAuthException catch (e) {
      errorMessage.value = e.message ?? 'Signup failed';
      return false;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> signInHandyman(String email, String password) async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      UserCredential cred = await _authService.signIn(email, password);
      bool isHandyman = await _authService.isHandymanAccount(cred.user!.uid);
      if (!isHandyman) {
        throw Exception(
            'This account is not registered as a handyman. Try signing up first or use user login.');
      }
      
      _handleSuccessfulLogin(cred.user!.uid, true); 
      
      return true;
    } on FirebaseAuthException catch (e) {
      errorMessage.value = e.message ?? 'Login failed';
      return false;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    await _googleCtrl.signOut(); 
    final AppController appController = Get.find<AppController>();
    await appController.signOut();
  }

  void _handleSuccessfulLogin(String userId, bool isUser) {
    final AppController appController = Get.find<AppController>();
    
    String userType = isUser ? 'user' : 'handymen';
    appController.onLoginSuccess(userId, userType);
    
    if (isUser) {
      Get.offAllNamed('/user-home');
      print('Navigating to user home screen');
    } else {
      Get.offAllNamed('/handyman-home');
      print('Navigating to handyman home screen');
    }
  }

  Future<UserModel?> getUserData(String uid) async {
    try {
      DocumentSnapshot doc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();
      if (doc.exists) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        return UserModel(
          id: uid,
          name: data['name'],
          email: data['email'],
          phone: data['phone'] ?? '',
          imagePath: data['imagePath'] ?? '',
          address: data['address'] ?? '',
        );
      }
      return null;
    } catch (e) {
      errorMessage.value = e.toString();
      return null;
    }
  }

  Future<HandymanModel?> getHandymanData(String uid) async {
    try {
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('handymen')
          .doc(uid)
          .get();
      if (doc.exists) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        return HandymanModel(
          name: data['name'],
          jobTitle: data['jobTitle'],
          rate: data['rate'],
          imagePath: data['imagePath'] ?? '',
        );
      }
      return null;
    } catch (e) {
      errorMessage.value = e.toString();
      return null;
    }
  }

  // Google Sign-In for User
  Future<bool> googleSignInUser() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final OAuthCredential? credential = await _googleCtrl.signIn(); // Use separated controller
      if (credential == null) {
        errorMessage.value = 'Google Sign-In canceled';
        return false;
      }

      UserCredential cred = await FirebaseAuth.instance.signInWithCredential(credential);
      final uid = cred.user!.uid;

      // Check if user document exists; if not, create one (default values)
      bool isUser = await _authService.isUserAccount(uid);
      if (!isUser) {
        await _authService.createUserDocument(uid, {
          'name': cred.user!.displayName ?? 'User',
          'email': cred.user!.email ?? '',
          'location': '', 
          'address': '', 
        });
      }

      _handleSuccessfulLogin(uid, true); 
      return true;
    } on FirebaseAuthException catch (e) {
      errorMessage.value = e.message ?? 'Google Sign-In failed';
      return false;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Google Sign-In for Handyman
  Future<bool> googleSignInHandyman() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final OAuthCredential? credential = await _googleCtrl.signIn(); 
      if (credential == null) {
        errorMessage.value = 'Google Sign-In canceled';
        return false;
      }

      UserCredential cred = await FirebaseAuth.instance.signInWithCredential(credential);
      final uid = cred.user!.uid;

      // Check if handyman document exists; if not, create one (default values)
      bool isHandyman = await _authService.isHandymanAccount(uid);
      if (!isHandyman) {
        await _authService.createHandymanDocument(uid, {
          'name': cred.user!.displayName ?? 'Handymen',
          'jobTitle': 'Unspecified', 
          'rate': 0,
          'imagePath': cred.user!.photoURL ?? '',
          'phone': cred.user!.phoneNumber ?? '',
          'email': cred.user!.email ?? '',
          'location': '', 
          'experience': 0,
          'bio': '',
          'nationalId': '',
          'username': cred.user!.displayName ?? '',
        });
      }

      _handleSuccessfulLogin(uid, false); 
      return true;
    } on FirebaseAuthException catch (e) {
      errorMessage.value = e.message ?? 'Google Sign-In failed';
      return false;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}