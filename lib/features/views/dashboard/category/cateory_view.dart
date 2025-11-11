import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:your_gate/features/controllers/dashboard_controllers/cart_controller.dart';
import 'package:your_gate/features/controllers/dashboard_controllers/category_controller.dart';
import 'package:your_gate/features/views/dashboard/product_detail/product_detail_view.dart';
import 'package:your_gate/utils/constants/colors.dart';
import '../home/home_view.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CategoryController());
    final cartController = Get.put(CartController());
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Categories",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: TColors.primary,
        centerTitle: true,
        elevation: 1,
      ),
      body: Obx(() {
        if (controller.categories.length == 1) {
          return const Center(child: CircularProgressIndicator());
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category Chips
            SizedBox(
              height: 50,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                scrollDirection: Axis.horizontal,
                itemCount: controller.categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = controller.categories[index];
                  return Obx(() {
                    final isSelected =
                        controller.selectedCategory.value == category;

                    return GestureDetector(
                      onTap: () => controller.selectCategory(category),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color:
                              isSelected ? TColors.primary : Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: TColors.primary),
                        ),
                        child: Center(
                          child: Text(
                            category,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    );
                  });
                },
              ),
            ),

            // Product Grid
            Expanded(
              child: Obx(() {
                final items = controller.filteredProducts;
                if (items.isEmpty) {
                  return const Center(
                    child: Text("No products available"),
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(10),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.54,
                  ),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final product = items[index];
                    return InkWell(
                      onTap:()=>Get.to(()=>ProductDetailView(product: product)),
                      child: TProductCard(
                        product: product,
                        theme: theme,
                        cartController: cartController,
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        );
      }),
    );
  }
}
