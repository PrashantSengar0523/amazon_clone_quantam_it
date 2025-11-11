import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:your_gate/common/widgets/app_button/t_app_button.dart';
import 'package:your_gate/features/controllers/dashboard_controllers/cart_controller.dart';
import 'package:your_gate/features/models/dashboard_models/product_model.dart';
import 'package:your_gate/features/views/dashboard/product_detail/product_detail_view.dart';
import 'package:your_gate/features/views/dashboard/product_search/product_search.dart';
import 'package:your_gate/utils/constants/colors.dart';
import 'package:your_gate/utils/constants/sizes.dart';
import '../../../controllers/dashboard_controllers/home_controller.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final HomeController homeController = Get.put(HomeController());
  final CartController cartController = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: TColors.primary.withOpacity(0.7),
        elevation: 0,
        title: Image.network(
          'https://static.vecteezy.com/system/resources/previews/014/018/563/non_2x/amazon-logo-on-transparent-background-free-vector.jpg',
          height: 60,
          width: 60,
          fit: BoxFit.contain,
        ),
        actions: [
          Obx(() => Stack(
                alignment: Alignment.topRight,
                children: [
                  IconButton(
                    icon: const Icon(Iconsax.shopping_bag, color: Colors.white),
                    onPressed: () {
                      homeController.seedProducts();
                    },
                  ),
                  if (cartController.totalItems > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: CircleAvatar(
                        radius: 8,
                        backgroundColor: Colors.red,
                        child: Text(
                          cartController.totalItems.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              )),
          const SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: TColors.primary.withOpacity(0.7),
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
            child: InkWell(
              onTap: () => Get.to(() => const ProductSearch()),
              child: Container(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Iconsax.search_favorite),
                    const SizedBox(width: TSizes.spaceBtwItems),
                    Text(
                      "Search For Products",
                      style: theme.textTheme.bodyMedium!.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (homeController.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              final products = homeController.filteredProducts;
              if (products.isEmpty) {
                return const Center(
                  child: Text(
                    "No products found",
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: () => homeController.fetchProducts(),
                child: GridView.builder(
                  padding: const EdgeInsets.all(10),
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.54,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return InkWell(
                      onTap: () => Get.to(() => ProductDetailView(product: product)),
                      child: TProductCard(
                        product: product,
                        theme: theme,
                        cartController: cartController,
                      ),
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class TProductCard extends StatelessWidget {
  const TProductCard({
    super.key,
    required this.product,
    required this.theme,
    required this.cartController,
  });

  final ProductModel product;
  final ThemeData theme;
  final CartController cartController;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 6,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.network(
                product.image,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Center(child: Icon(Icons.image, size: 60)),
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: theme.textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.categoryName,
                    style: theme.textTheme.bodySmall!.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        "₹${product.discountPrice}",
                        style: const TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "₹${product.price}",
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 7),
                  Obx(() {
                    final inCart = cartController.isInCart(product.id);
                    final qty = cartController.getQuantity(product.id);

                    return inCart
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _QtyButton(
                                icon: Icons.remove,
                                onTap: () => cartController.decrementQty(product.id),
                              ),
                              Text(
                                qty.toString(),
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              _QtyButton(
                                icon: Icons.add,
                                onTap: () => cartController.incrementQty(product.id),
                              ),
                            ],
                          )
                        : TAppButton(
                            text: "Add to Cart",
                            height: 34,
                            padding: const EdgeInsets.all(TSizes.sm/1.2),
                            onPressed: () => cartController.addToCart(product),
                          );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QtyButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: TColors.primary.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: InkWell(
        onTap: onTap,
        child: Icon(icon, color: TColors.primary),
      ),
    );
  }
}
