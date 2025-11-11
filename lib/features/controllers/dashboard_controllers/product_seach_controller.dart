import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:your_gate/features/models/dashboard_models/product_model.dart';

class ProductSearchController extends GetxController {
  final searchQuery = ''.obs;
  final searchResults = <ProductModel>[].obs;
  final isLoading = false.obs;

  void onSearchChanged(String query) {
    searchQuery.value = query.trim();
    if (query.isEmpty) {
      searchResults.clear();
      return;
    }
    _fetchResults(query);
  }

  Future<void> _fetchResults(String query) async {
    isLoading.value = true;
    try {
      final productsSnapshot = await FirebaseFirestore.instance
          .collection('products')
          .get();

      final allProducts = productsSnapshot.docs.map((doc) {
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

      final filtered = allProducts.where((p) {
        final q = query.toLowerCase();
        return p.name.toLowerCase().contains(q) ||
            p.categoryName.toLowerCase().contains(q);
      }).toList();

      searchResults.assignAll(filtered);
    } catch (e) {
      print("Error fetching search results: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
