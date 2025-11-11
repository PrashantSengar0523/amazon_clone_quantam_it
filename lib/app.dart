import 'package:your_gate/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'utils/constants/text_strings.dart';
import 'utils/theme/theme.dart';

final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
  scaffoldMessengerKey: scaffoldMessengerKey,
  title: TTexts.appName,
  theme: TAppTheme.lightTheme,
  // darkTheme: TAppTheme.darkTheme,
  debugShowCheckedModeBanner: false,
  getPages: AppPages.pages,
  initialRoute: AppPages.initialRoute, // ✅ THIS IS REQUIRED

);

  }
}
