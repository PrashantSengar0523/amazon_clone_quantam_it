import 'package:your_gate/firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app.dart';
import 'package:firebase_core/firebase_core.dart';

/// Entry point of Flutter App
Future<void> main() async {
  /// Ensure that widgets are initialized
  WidgetsFlutterBinding.ensureInitialized();

  Get.config(enableLog: true, defaultTransition: Transition.fadeIn);

  /// Initialize firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  /// Initialize GetX Local Storage
  await GetStorage.init();

  /// Main App Starts here...
  runApp(const App());
}
