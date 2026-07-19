import 'package:cloud_firestore/cloud_firestore.dart';

/// Represents a document in the 'inventory' Firestore collection.
/// One document = one product's stock level at one branch.
class InventoryModel {
  final String inventoryId;
  final String branchId;
  final String productId;
  final int quantity;
  final int reorderPoint; // "Reorder pt." column in the Inventory mockup
  final String movement; // "Fast" | "Slow" — the "Movement" column
  final DateTime? lastUpdated;

  InventoryModel({
    required this.inventoryId,
    required this.branchId,
    required this.productId,
    required this.quantity,
    required this.reorderPoint,
    required this.movement,
    this.lastUpdated,
  });

  /// Derived, not stored: the mockup's "Status" pill (Ok / Low Stock) is
  /// just quantity vs reorderPoint compared live — no need to persist it
  /// separately in Firestore, since it would go stale as quantity changes.
  bool get isLowStock => quantity < reorderPoint;

  factory InventoryModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return InventoryModel(
      inventoryId: doc.id,
      branchId: data['branchId'] ?? '',
      productId: data['productid'] ?? data['productId'] ?? '',
      quantity: (data['quantity'] ?? 0).toInt(),
      reorderPoint: (data['reorderPoint'] ?? 0).toInt(),
      movement: data['movement'] ?? 'Slow',
      lastUpdated: (data['lastUpdated'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'branchId': branchId,
      'productid': productId,
      'quantity': quantity,
      'reorderPoint': reorderPoint,
      'movement': movement,
      'lastUpdated': FieldValue.serverTimestamp(),
    };
  }
}