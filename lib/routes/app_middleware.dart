import 'package:your_gate/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final user = FirebaseAuth.instance.currentUser;

    // If not logged in → redirect to login
    if (user == null) {
      return const RouteSettings(name: AppRoutes.loginView);
    }

    // If logged in → continue to requested page
    return null;
  }
}
