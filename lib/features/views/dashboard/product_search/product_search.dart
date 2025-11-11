import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:your_gate/features/controllers/dashboard_controllers/cart_controller.dart';
import 'package:your_gate/features/views/dashboard/product_detail/product_detail_view.dart';
import 'package:your_gate/utils/constants/colors.dart';
import '../../../../common/widgets/text_fields/text_field.dart';
import '../../../controllers/dashboard_controllers/product_seach_controller.dart';
import '../home/home_view.dart';

class ProductSearch extends StatelessWidget {
  const ProductSearch({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductSearchController());
    final cartController = Get.put(CartController());
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColors.primary,
        leading: InkWell(
          onTap: () => Get.back(),
          child: Icon(Iconsax.arrow_left,color: TColors.white,)),
        title: TTextField(
          cursorColor: TColors.white,
          focusBorderColor: TColors.white,
          hintText: "Search products...",
          hintTextColor: Colors.white,
          onChanged: controller.onSearchChanged,
        ),
      ),
      body: Obx(() {
        if (controller.searchQuery.isEmpty) {
          return const Center(
            child: Text(
              "Start typing to search products",
              style: TextStyle(color: Colors.black54),
            ),
          );
        }

        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final results = controller.searchResults;
        if (results.isEmpty) {
          return const Center(
            child: Text("No matching products found"),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(10),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.54,
          ),
          itemCount: results.length,
          itemBuilder: (context, index) {
            final product = results[index];
            return InkWell(
              onTap: ()=>Get.to(()=>ProductDetailView(product: product)),
              child: TProductCard(
                product: product,
                theme: theme,
                cartController: cartController,
              ),
            );
          },
        );
      }),
    );
  }
}
