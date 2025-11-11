import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../models/dashboard_models/product_model.dart';

class CategoryController extends GetxController {
  final categories = ['All'].obs;
  final selectedCategory = 'All'.obs;
  final products = <ProductModel>[].obs;
  final filteredProducts = <ProductModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchProducts();
  }

  Future<void> fetchCategories() async {
    final snapshot = await FirebaseFirestore.instance.collection('categories').get();
    final names = snapshot.docs.map((doc) => doc['name'].toString()).toList();
    categories.addAll(names);
  }

  Future<void> fetchProducts() async {
    final snapshot = await FirebaseFirestore.instance.collection('products').get();
    final fetched = snapshot.docs.map((doc) {
      final data = doc.data();
      return ProductModel(
        id: doc.id,
        name: data['name'] ?? '',
        image: data['image'] ?? '',
        price: (data['price'] ?? 0),
        discountPrice: data['discountPrice'] ?? 0,
        categoryName: data['categoryName'] ?? '',
        categoryId: data['categoryId'] ?? '',
        shortDescription: data['shortDescription'] ?? '',
        description: data['description'] ?? '',
        stock: data['stock'] ?? 0,
        createdAt: data['createdAt'] ?? Timestamp.now(),
      );
    }).toList();
    products.assignAll(fetched);
    filteredProducts.assignAll(fetched);
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
    if (category == 'All') {
      filteredProducts.assignAll(products);
    } else {
      filteredProducts.assignAll(
        products.where((p) => p.categoryName == category).toList(),
      );
    }
  }
}
