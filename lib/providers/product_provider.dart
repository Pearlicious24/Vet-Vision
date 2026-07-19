import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:vet_vision/models/product_model.dart';
import '../services/firestore_service.dart';

/// Second provider example — shows the SAME pattern as AuthProvider,
/// but for a data collection instead of authentication. Once you've
/// understood this one, ProductProvider's shape can be copy-pasted to
/// make SaleProvider, PetProvider, InventoryProvider, etc.
class ProductProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  List<ProductModel> _products = [];
  List<ProductModel> get products => _products;

  /// Call this once (e.g. in initState of the products screen) to start
  /// listening. Every time Firestore's 'products' collection changes,
  /// this callback fires and notifyListeners() rebuilds the UI.
 void listenToProducts() {
  try {
    FirebaseFirestore.instance
        .collection('products')
        .snapshots()
        .listen((snapshot) {
          // Dito napupunta ang data kapag successful ang stream
          _products = snapshot.docs.map((doc) => ProductModel.fromDocument(doc)).toList();
          notifyListeners();
        }, onError: (dynamic error) {
          // HAHARANGIN ANG WEB INTERPRETER CRASH:
          print("🚨 FIRESTORE STREAM ERROR DETECTED:");
          print(error.toString()); 
        });
  } catch (e) {
    print("🚨 INITIALIZATION/CRITICAL ERROR: $e");
  }
}

  Future<void> addProduct(ProductModel product) async {
    await _firestoreService.addProduct(product);
    // No need to manually refresh _products — the stream above already
    // pushes the update automatically.
  }

  Future<void> updateProduct(String id, ProductModel product) async {
    await _firestoreService.updateProduct(id, product);
  }

  Future<void> deleteProduct(String id) async {
    await _firestoreService.deleteProduct(id);
  }
}