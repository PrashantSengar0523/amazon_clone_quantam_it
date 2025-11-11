
import 'package:your_gate/bindings/app_bindings.dart';
import 'package:get/get.dart';
import '../features/views/auth_views/login/login_view.dart';
import '../features/views/auth_views/splash/splash_view.dart';
import 'app_routes.dart';
import 'package:your_gate/navigation_menu.dart';

class AppPages {
  static String initialRoute = AppRoutes.splashView;

  static final List<GetPage> pages = [
    /// ----------- Auth Routes ----------- ///
    GetPage(
      name: AppRoutes.splashView,
      page: () => SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.loginView,
      page: () => LoginView(),
      binding: LoginBindings(),
    ),

    /// ----------- App Routes ----------- ///
    GetPage(
      name: AppRoutes.navigationView,
      page: () => NavigationMenu(),
      // Add bindings here if needed
    ),

    /// ----------- Protected Routes ----------- ///
    // GetPage(
    //   name: AppRoutes.navigationView,
    //   page: () => NavigationMenu(),
    //   bindings: [
    //     DashboardBindings(),
    //     HomeBindings(),
    //     ProfileBindings(),
    //     CategoryBindings()
    //   ],
    //   middlewares: [AuthMiddleware()], 
    // ),
    // GetPage(
    //   name: AppRoutes.homeView,
    //   page: () => HomeView(),
    //   bindings: [HomeBindings(), ProfileBindings()],
    //   middlewares: [AuthMiddleware()], 
    // ),
    // GetPage(
    //   name: AppRoutes.categoryView,
    //   page: () => CategoryView(),
    //   binding: CategoryBindings(),
    //   middlewares: [AuthMiddleware()], 
    // ),
    // GetPage(
    //   name: AppRoutes.profileView,
    //   page: () => ProfileView(),
    //   binding: ProfileBindings(),
    //   middlewares: [AuthMiddleware()], 
    // ),
  ];
}

