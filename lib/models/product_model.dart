import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String productId;
  final String productName;
  final String category;
  final String description;
  final double unitPrice;

  ProductModel({
    required this.productId,
    required this.productName,
    required this.category,
    required this.description,
    required this.unitPrice,
  });

  factory ProductModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ProductModel(
      productId: doc.id,
      productName: data['productName'] ?? '',
      category: data['category'] ?? '',
      description: data['description'] ?? '',
      unitPrice: (data['unitPrice'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productName': productName,
      'category': category,
      'description': description,
      'unitPrice': unitPrice,
    };
  }
}