import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:your_gate/features/controllers/auth_controllers/splash_controller.dart';

class SplashView extends StatelessWidget {
  SplashView({super.key});

  final controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.network('https://static.vecteezy.com/system/resources/previews/014/018/563/non_2x/amazon-logo-on-transparent-background-free-vector.jpg',height: 200,width: 200,fit: BoxFit.contain,),
        // Text("Splash Screen",style: Theme.of(context).textTheme.displaySmall?.copyWith(fontStyle: FontStyle.italic),),
      ),
    );
  }
}
