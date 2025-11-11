import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../models/dashboard_models/product_model.dart';

class HomeController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var isLoading = true.obs;
  var products = <ProductModel>[].obs;
  var searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  /// Fetch all products 
  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      final snapshot = await _firestore.collection('products').get();

      products.value = snapshot.docs
          .map((doc) => ProductModel.fromDocument(doc))
          .toList();
    } catch (e) {
      print("Error fetching products: $e");
    } finally {
      isLoading.value = false;
    }
  }

  List<ProductModel> get filteredProducts {
    final query = searchQuery.value.toLowerCase();
    if (query.isEmpty) return products;
    return products
        .where((p) =>
            p.name.toLowerCase().contains(query) ||
            p.categoryName.toLowerCase().contains(query))
        .toList();
  }

Future<void> seedProducts() async {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  final List<Map<String, dynamic>> products = [
    // 🔹 ELECTRONICS
    {
      'name': 'Bluetooth Speaker',
      'categoryId': 'ufc1sL53iRh2Vme7dYLt',
      'categoryName': 'Electronics',
      'image': 'https://images.unsplash.com/photo-1585386959984-a41552231693?auto=format&fit=crop&w=600&q=80',
      'price': 3499,
      'discountPrice': 2299,
      'shortDescription': 'Portable wireless Bluetooth speaker.',
      'description': 'Compact design, waterproof, deep bass, 12hr battery.',
      'stock': 40,
      'createdAt': Timestamp.now(),
    },
    {
      'name': 'Wireless Earbuds',
      'categoryId': 'ufc1sL53iRh2Vme7dYLt',
      'categoryName': 'Electronics',
      'image': 'https://images.unsplash.com/photo-1590658268037-6d1e6c2c5d0b?auto=format&fit=crop&w=600&q=80',
      'price': 2799,
      'discountPrice': 1799,
      'shortDescription': 'Noise-cancelling TWS earbuds.',
      'description': 'Bluetooth 5.3, fast charging, clear sound & mic.',
      'stock': 60,
      'createdAt': Timestamp.now(),
    },

    // 🔹 FASHION
    {
      'name': 'Men\'s Denim Jacket',
      'categoryId': 'CQLVZofrJGKvaZBlubOM',
      'categoryName': 'Fashion',
      'image': 'https://images.unsplash.com/photo-1534126511673-b6899657816a?auto=format&fit=crop&w=600&q=80',
      'price': 2999,
      'discountPrice': 2199,
      'shortDescription': 'Classic blue denim jacket for men.',
      'description': 'Slim-fit design, button closure, chest pockets.',
      'stock': 35,
      'createdAt': Timestamp.now(),
    },
    {
      'name': 'Women\'s Floral Dress',
      'categoryId': 'CQLVZofrJGKvaZBlubOM',
      'categoryName': 'Fashion',
      'image': 'https://images.unsplash.com/photo-1520975918318-3e58e6ef1b36?auto=format&fit=crop&w=600&q=80',
      'price': 2499,
      'discountPrice': 1699,
      'shortDescription': 'Lightweight floral printed summer dress.',
      'description': 'Soft rayon fabric, perfect for daily comfort.',
      'stock': 20,
      'createdAt': Timestamp.now(),
    },

    // 🔹 FOOTWEAR
    {
      'name': 'Running Shoes',
      'categoryId': 'sWXGqfmFoYtm2KZcvsBS',
      'categoryName': 'Footwear',
      'image': 'https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?auto=format&fit=crop&w=600&q=80',
      'price': 3499,
      'discountPrice': 2499,
      'shortDescription': 'Lightweight running shoes for men.',
      'description': 'Breathable mesh design, cushioned sole.',
      'stock': 45,
      'createdAt': Timestamp.now(),
    },
    {
      'name': 'Women\'s Sneakers',
      'categoryId': 'sWXGqfmFoYtm2KZcvsBS',
      'categoryName': 'Footwear',
      'image': 'https://images.unsplash.com/photo-1589182373726-e4f658ab50f0?auto=format&fit=crop&w=600&q=80',
      'price': 2999,
      'discountPrice': 1999,
      'shortDescription': 'Trendy white sneakers for women.',
      'description': 'Comfortable, lightweight, stylish for casual wear.',
      'stock': 35,
      'createdAt': Timestamp.now(),
    },

    // 🔹 FURNITURE
    {
      'name': 'Recliner Chair',
      'categoryId': '6XJaRi4f3qp1JbY0TaoP',
      'categoryName': 'Furniture',
      'image': 'https://images.unsplash.com/photo-1616628188550-8f9b91c2a770?auto=format&fit=crop&w=600&q=80',
      'price': 12999,
      'discountPrice': 9999,
      'shortDescription': 'Luxury fabric recliner for living room.',
      'description': 'Soft upholstery, adjustable positions, wooden frame.',
      'stock': 10,
      'createdAt': Timestamp.now(),
    },
    {
      'name': 'Bookshelf Organizer',
      'categoryId': '6XJaRi4f3qp1JbY0TaoP',
      'categoryName': 'Furniture',
      'image': 'https://images.unsplash.com/photo-1616627560427-74f5b6b5e7f2?auto=format&fit=crop&w=600&q=80',
      'price': 4999,
      'discountPrice': 3499,
      'shortDescription': '5-tier wooden bookshelf organizer.',
      'description': 'Modern engineered wood design with matte finish.',
      'stock': 12,
      'createdAt': Timestamp.now(),
    },
  ];

  final batch = firestore.batch();
  final productsRef = firestore.collection('products');

  for (var product in products) {
    final docRef = productsRef.doc();
    batch.set(docRef, product);
  }

  await batch.commit();
  print("✅ 8 Products added successfully!");
}



}
