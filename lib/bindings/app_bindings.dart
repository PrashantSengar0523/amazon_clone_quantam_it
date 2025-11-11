
import 'package:your_gate/features/controllers/auth_controllers/login_controller.dart';
import 'package:your_gate/features/controllers/auth_controllers/splash_controller.dart';
import 'package:your_gate/navigation_menu.dart';
import 'package:get/get.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashController(), fenix: true);
  }
}

class LoginBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController(),);
  }
}



class DashboardBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BottomNavController(),);
  }
}

// class HomeBindings extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut(() => HomeController(),);
//   }
// }

// class CategoryBindings extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut(() => CategoryController(),);
//   }
// }

// class OnePageBindings extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut(() => OnePageController(),);
//   }
// }

// class ProfileBindings extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut(() => ProfileController(),);
//   }  
// }