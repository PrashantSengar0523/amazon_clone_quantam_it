// // ignore_for_file: deprecated_member_use

// import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
// import 'package:your_gate/common/widgets/app_button/t_app_button.dart';
// import 'package:your_gate/features/controllers/dashboard_controllers/profile_controller/shipping_address_controller.dart';
// import 'package:your_gate/features/views/dasboard_views/cart/cart_view.dart';
// import 'package:your_gate/features/views/dasboard_views/category/category_view.dart';
// import 'package:your_gate/features/views/dasboard_views/home/home_view.dart';
// import 'package:your_gate/features/views/dasboard_views/one_page/one_page_view.dart';
// import 'package:your_gate/features/views/dasboard_views/profile/profile_view.dart';
// import 'package:your_gate/utils/constants/colors.dart';
// import 'package:your_gate/utils/constants/image_strings.dart';
// import 'package:your_gate/utils/constants/sizes.dart';
// import 'package:your_gate/utils/helpers/helper_functions.dart';
// import 'package:your_gate/utils/popups/dialogs.dart';
// import 'package:curved_navigation_bar/curved_navigation_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:iconsax/iconsax.dart';

// class TestScreen extends StatelessWidget {
//   final TestNavController navController = Get.put(TestNavController());
//   final NotchBottomBarController _barController = NotchBottomBarController(
//     index: 0,
//   ); // initialize here

//   final List<Widget> pages = [
//     HomeView(),
//     CategoryView(),
//     OnePageView(),
//     CartView(),
//     ProfileView(),
//   ];

//   TestScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final darkmode = THelperFunctions.isDarkMode(context);
//     final textStyle = Theme.of(context).textTheme;

//     return Obx(
//       () => Scaffold(
//         body: WillPopScope(
//           child: pages[navController.currentIndex.value],
//           onWillPop: () async {
//             return await navController.onWillPop(context);
//           },
//         ),

// bottomNavigationBar: Padding(
//   padding: EdgeInsets.zero,
//   child: SizedBox(
//     child: AnimatedNotchBottomBar(
//       durationInMilliSeconds: 500,
//       notchBottomBarController: _barController,
//       kIconSize: TSizes.iconMd,
//       kBottomRadius: 0,
//       color: TColors.primary,
//       notchColor: TColors.primary,
//       removeMargins: true,
//       showLabel: true,
//       shadowElevation: 0,
//       bottomBarWidth: MediaQuery.of(context).size.width,

//       bottomBarItems: [
//         BottomBarItem(
//           inActiveItem: Image.asset(TImages.homeNav,scale: 12,color: TColors.white,),
//           activeItem: Image.asset(TImages.homeNav,scale: 12,color: TColors.white,),
//           itemLabelWidget: Text(
//                           "Home",
//                           style: const TextStyle(fontSize: 11),
//                         ),
//         ),
//         BottomBarItem(
//            inActiveItem: Image.asset(TImages.categoryNav,scale: 12,color: TColors.white,),
//           activeItem: Image.asset(TImages.categoryNav,scale: 12,color: TColors.white,),
//           itemLabelWidget: Text(
//                           "Category",
//                           style: const TextStyle(fontSize: 11),
//                         ),
//         ),
//         BottomBarItem(
//           inActiveItem: Image.asset(TImages.oneViewNav,scale: 12,color: TColors.white,),
//           activeItem: Image.asset(TImages.oneViewNav,scale: 12,color: TColors.white,),
//           itemLabelWidget: Text(
//                           "One View",
//                           style: const TextStyle(fontSize: 11),
//                         ),
//         ),
//         BottomBarItem(
//           inActiveItem: Image.asset(TImages.cartNav,scale: 12,color: TColors.white,),
//           activeItem: Image.asset(TImages.cartNav,scale: 12,color: TColors.white,),
//           itemLabelWidget: Text(
//                           "Cart",
//                           style: const TextStyle(fontSize: 11),
//                         ),
//         ),
//         BottomBarItem(
//          inActiveItem: Image.asset(TImages.profileNav,scale: 12,color: TColors.white,),
//           activeItem: Image.asset(TImages.profileNav,scale: 12,color: TColors.white,),
//           itemLabelWidget: Text(
//                           "Profile",
//                           style: const TextStyle(fontSize: 11),
//                         ),
//         ),
//       ],

//       onTap: (index) {
//         navController.changeTab(index);
//         _barController.jumpTo(index);
//       },
//     ),
//   ),
// ),


//       ),
//     );
//   }
// }

// class TestNavController extends GetxController {
//   var currentIndex = 0.obs;
//   final ShippingAddressController controller = Get.put(
//     ShippingAddressController(),
//     tag: "ShippingAddressController",
//   );

//   @override
//   void onInit() {
//     controller.getAddresses();
//     super.onInit();
//   }

//   void changeTab(int index) {
//     currentIndex.value = index;
//   }

//   final List<Map<String, dynamic>> tabs = [
//     {'icon': Iconsax.home_2, 'label': 'Home'},
//     {'icon': Iconsax.category, 'label': 'Category'},
//     {'icon': Iconsax.repeate_one, 'label': 'One View'},
//     {'icon': Iconsax.shopping_bag, 'label': 'Cart'},
//     {'icon': Iconsax.user, 'label': 'Profile'},
//   ];

//   /// --------------- Twice Back Press With App Exit Dialog --------------------///
//   DateTime? currentBackPressTime;
//   Future<bool> onWillPop(BuildContext context) async {
//     DateTime now = DateTime.now();

//     if (currentBackPressTime == null ||
//         now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
//       currentBackPressTime = now;

//       return false; // Don't exit yet
//     } else {
//       exitAppDialog(context); // Show dialog on second press
//       return false; // Prevent immediate exit
//     }
//   }

//   void exitAppDialog(BuildContext context) {
//     final textStyle = Theme.of(context).textTheme;
//     final darkmode = THelperFunctions.isDarkMode(context);

//     TDialogs.defaultDialog(
//       context: context,
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             "Exit App",
//             style: textStyle.headlineMedium?.copyWith(
//               color: TColors.accent,
//               fontWeight: FontWeight.w800,
//             ),
//           ),
//           SizedBox(height: TSizes.spaceBtwItems / 2.5),
//           Text(
//             "Are you sure you want to close the application?",
//             textAlign: TextAlign.center,
//             style: textStyle.headlineMedium?.copyWith(
//               color: darkmode ? TColors.grey : TColors.textSecondary,
//               fontWeight: FontWeight.w500,
//               fontSize: TSizes.md / 1.15,
//             ),
//           ),
//           SizedBox(height: TSizes.spaceBtwItems),

//           Row(
//             children: [
//               Expanded(
//                 child: TAppOutlinedButton(
//                   text: "No",
//                   height: 36,
//                   borderColor: TColors.accent,
//                   textColor: TColors.accent,
//                 ),
//               ),
//               SizedBox(width: TSizes.spaceBtwItems),
//               Expanded(
//                 child: TAppButton(
//                   text: "Yes",
//                   height: 36,
//                   color: TColors.accent,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
