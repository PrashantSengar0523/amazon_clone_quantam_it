// ignore_for_file: avoid_print
import 'dart:async';
import 'package:your_gate/utils/constants/api_constants.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _handleNavigation();
  }

  Future<void> _handleNavigation() async {
    await Future.delayed(const Duration(seconds: 2));

    try {
      final user = FirebaseAuth.instance.currentUser;
      final storedToken = storageService.read(authTokenKey);

      final bool isLoggedIn = user != null && storedToken != null && storedToken.isNotEmpty;

      if (isLoggedIn) {
        Get.offAllNamed(AppRoutes.navigationView);
      } else {
        print("No user found");
        storageService.remove(authTokenKey); 
        Get.offAllNamed(AppRoutes.loginView);
      }
    } catch (e) {
      print("Error in splash check: $e");
      storageService.remove(authTokenKey);
      Get.offAllNamed(AppRoutes.loginView);
    }
  }
}
