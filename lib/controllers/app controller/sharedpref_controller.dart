import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AppController extends GetxController {
  static const String _hasSeenOnboardingKey = 'has_seen_onboarding';
  
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  var isLoading = true.obs;
  var hasSeenOnboarding = false.obs;
  var isAuthenticated = false.obs;
  var userType = ''.obs; 
  
  @override
  void onInit() {
    super.onInit();
    initializeApp();
  }
  
  Future<void> initializeApp() async {
    try {
      isLoading.value = true;
      
      await _checkOnboardingStatus();
      await _checkAuthenticationStatus();
      
    } catch (e) {
      print('Error initializing app: $e');
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<void> _checkOnboardingStatus() async {
    final prefs = await SharedPreferences.getInstance();
    hasSeenOnboarding.value = prefs.getBool(_hasSeenOnboardingKey) ?? false;
  }
  
  Future<void> _checkAuthenticationStatus() async {
    final currentUser = _auth.currentUser;
    
    if (currentUser != null) {
      isAuthenticated.value = true;
      await _determineUserType(currentUser.uid);
    } else {
      isAuthenticated.value = false;
      userType.value = '';
    }
  }
  
  Future<void> _determineUserType(String uid) async {
    try {
      final userDoc = await _firestore.collection('users').doc(uid).get();
      
      if (userDoc.exists) {
        userType.value = 'user';
        return;
      }
      
      final handymanDoc = await _firestore.collection('handymen').doc(uid).get();
      
      if (handymanDoc.exists) {
        userType.value = 'handyman';
        return;
      }
      
      await signOut();
      
    } catch (e) {
      print('Error determining user type: $e');
      await signOut();
    }
  }
  
  Future<void> completeOnboarding() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_hasSeenOnboardingKey, true);
      hasSeenOnboarding.value = true;
    } catch (e) {
      print('Error completing onboarding: $e');
    }
  }
  
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      isAuthenticated.value = false;
      userType.value = '';
      
      Get.offAllNamed('/login');
    } catch (e) {
      print('Error signing out: $e');
    }
  }
  
  void onLoginSuccess(String userId, String type) {
    isAuthenticated.value = true;
    userType.value = type;
  }

  Future<Map<String, dynamic>?> getCurrentUserData() async {
    try {
      final currentUser = _auth.currentUser;
      if (currentUser == null) return null;

      if (userType.value == 'user') {
        final userDoc = await _firestore.collection('users').doc(currentUser.uid).get();
        if (userDoc.exists) {
          return userDoc.data();
        }
      } else if (userType.value == 'handyman') {
        final handymanDoc = await _firestore.collection('handymen').doc(currentUser.uid).get();
        if (handymanDoc.exists) {
          return handymanDoc.data();
        }
      }
      return null;
    } catch (e) {
      print('Error getting current user data: $e');
      return null;
    }
  }

  String getCurrentUserId() {
    return _auth.currentUser?.uid ?? '';
  }
  
  Future<void> resetAppState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_hasSeenOnboardingKey);
    await signOut();
    hasSeenOnboarding.value = false;
    Get.offAllNamed('/splash');
  }
}
