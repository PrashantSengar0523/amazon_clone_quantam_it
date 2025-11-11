// lib/models/product_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String id;
  final String name;
  final String categoryId; // Firestore category doc ID
  final String categoryName; // Optional for direct UI usage
  final String image;
  final int price;
  final int discountPrice;
  final String shortDescription;
  final String description;
  final int stock;
  final Timestamp createdAt;

  ProductModel({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.categoryName,
    required this.image,
    required this.discountPrice,
    required this.price,
    required this.shortDescription,
    required this.description,
    required this.stock,
    required this.createdAt,
  });

  // 🔹 Convert Firestore document → ProductModel
  factory ProductModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ProductModel(
      id: doc.id,
      name: data['name'] ?? '',
      categoryId: data['categoryId'] ?? '',
      categoryName: data['categoryName'] ?? '',
      image: data['image'] ?? '',
      price: data['price'] ?? 0,
      discountPrice: data['discountPrice'] ?? 0,
      shortDescription: data['shortDescription'] ?? '',
      description: data['description'] ?? '',
      stock: data['stock'] ?? 0,
      createdAt: data['createdAt'] ?? Timestamp.now(),
    );
  }

  // 🔹 Convert ProductModel → Map (for Firestore write)
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'categoryId': categoryId,
      'categoryName': categoryName,
      'image': image,
      'price': price,
      'discountPrice': discountPrice,
      'shortDescription': shortDescription,
      'description': description,
      'stock': stock,
      'createdAt': createdAt,
    };
  }
}
