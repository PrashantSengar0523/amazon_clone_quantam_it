import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:your_gate/features/controllers/auth_controllers/login_controller.dart';
import 'package:your_gate/features/views/dashboard/cart/cart_view.dart';
import 'package:your_gate/features/views/dashboard/category/cateory_view.dart';
import 'package:your_gate/features/views/dashboard/home/home_view.dart';
import 'package:your_gate/features/views/dashboard/profile/profile_view.dart';
import 'package:your_gate/utils/constants/colors.dart';

class NavigationMenu extends StatelessWidget {
  NavigationMenu({super.key});

  final BottomNavController navController = Get.put(BottomNavController());

  final LoginController controller = Get.put(LoginController());

  final List<Widget> pages = [
    HomeView(),
    CategoryView(),
    CartView(),
    ProfileView()
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          body: pages[navController.currentIndex.value],
          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: TColors.white,
            currentIndex: navController.currentIndex.value,
            onTap: (index) => navController.changeTab(index),
            type: BottomNavigationBarType.fixed,
            selectedItemColor: TColors.primary,
            unselectedItemColor: Colors.grey,
            showUnselectedLabels: true,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Iconsax.home_2),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Iconsax.category),
                label: 'Category',
              ),
              BottomNavigationBarItem(
                icon: Icon(Iconsax.shopping_cart),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Icon(Iconsax.user),
                label: 'Profile',
              ),
            ],
          ),
        ));
  }
}

class BottomNavController extends GetxController {
  var currentIndex = 0.obs;

  void changeTab(int index) {
    currentIndex.value = index;
  }
}
