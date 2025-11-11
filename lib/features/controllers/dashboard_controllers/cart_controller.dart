// lib/features/controllers/dashboard_controllers/cart_controller.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../models/dashboard_models/product_model.dart';

class CartController extends GetxController {
  final RxMap<String, int> _cartItems = <String, int>{}.obs;
  Map<String, int> get cartItems => _cartItems;

  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  String get _userId => _auth.currentUser?.uid ?? '';

  @override
  void onInit() {
    super.onInit();
    _loadCartFromFirebase();
  }

  /// Load user cart
  Future<void> _loadCartFromFirebase() async {
    if (_userId.isEmpty) return;

    try {
      final doc = await _firestore.collection('carts').doc(_userId).get();

      if (doc.exists) {
        final data = doc.data();
        if (data != null && data['items'] != null) {
          final Map<String, dynamic> items = Map<String, dynamic>.from(
            data['items'],
          );
          _cartItems.assignAll(items.map((k, v) => MapEntry(k, v as int)));
        }
      }
    } catch (e) {
      print('Error loading cart: $e');
    }
  }

  Future<void> _saveCartToFirebase() async {
    if (_userId.isEmpty) return;

    try {
      await _firestore.collection('carts').doc(_userId).set({
        'userId': _userId,
        'createdAt': FieldValue.serverTimestamp(),
        'items': _cartItems,
      }, SetOptions(merge: true));
    } catch (e) {
      print('Error saving cart: $e');
    }
  }

  bool isInCart(String productId) => _cartItems.containsKey(productId);

  int getQuantity(String productId) => _cartItems[productId] ?? 0;

  void addToCart(ProductModel product) {
    if (_cartItems.containsKey(product.id)) {
      _cartItems[product.id] = _cartItems[product.id]! + 1;
    } else {
      _cartItems[product.id] = 1;
    }
    _saveCartToFirebase();
  }

  void removeFromCart(String productId) {
    _cartItems.remove(productId);
    _saveCartToFirebase();
  }

  void incrementQty(String productId) {
    if (_cartItems.containsKey(productId)) {
      _cartItems[productId] = _cartItems[productId]! + 1;
      _saveCartToFirebase();
    }
  }

  void decrementQty(String productId) {
    if (_cartItems.containsKey(productId)) {
      if (_cartItems[productId]! > 1) {
        _cartItems[productId] = _cartItems[productId]! - 1;
      } else {
        _cartItems.remove(productId);
      }
      _saveCartToFirebase();
    }
  }

  int get totalItems => _cartItems.values.fold(0, (sum, qty) => sum + qty);
}
