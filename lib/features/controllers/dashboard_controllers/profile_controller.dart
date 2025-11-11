import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:your_gate/routes/app_routes.dart';
import 'package:your_gate/utils/constants/api_constants.dart';
import 'package:your_gate/utils/popups/dialogs.dart';

class ProfileController extends GetxController {
  final user = FirebaseAuth.instance.currentUser;
  final userData = {}.obs;
  final isLoading = false.obs;
  final pickedImage = Rx<File?>(null);


  @override
  void onInit() {
    print("Current user UID: ${user?.uid}");
    super.onInit();
    fetchUserDetails();
  }

  /// Fetch user details
  Future<void> fetchUserDetails() async {
    if (user == null) return;
    isLoading.value = true;

    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user!.uid)
          .get();

      if (doc.exists) {
        userData.value = doc.data()!;
      }
    } catch (e) {
      print("Error fetching user data: $e");
    } finally {
      isLoading.value = false;
    }
  }


 
/// Update user name 
Future<void> updateUserDetails({required String name}) async {
  if (user == null) return;

  if (name.trim().isEmpty) {
    TDialogs.customToast(message:  "Name cannot be empty");
    return;
  }

  isLoading.value = true;

  try {
    // Update Firestore
    await FirebaseFirestore.instance
        .collection('users')
        .doc(user!.uid)
        .update({'name': name});

    // Locally update reactive userData map
    userData.value = {
      ...userData,
      'name': name,
    };

    TDialogs.customToast(message:  "Profile updated successfully!",isSucces: true);
  } catch (e) {
    print("Error updating profile: $e");
    Get.snackbar("Error", "Failed to update profile");
  } finally {
    isLoading.value = false;
  }
}


  Future<void> logout() async {
    storageService.remove(authTokenKey);
    await FirebaseAuth.instance.signOut();
    Get.offAllNamed(AppRoutes.loginView);
  }

  Future<void> deleteAccount() async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user!.uid)
          .delete();
      await user!.delete();
      storageService.remove(authTokenKey);
      Get.offAllNamed(AppRoutes.loginView);
    } catch (e) {
      print("Error deleting account: $e");
    }
  }
}
