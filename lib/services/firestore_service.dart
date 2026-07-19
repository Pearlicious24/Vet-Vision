import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:vet_vision/models/inventory_model.dart';
import 'package:vet_vision/models/product_model.dart';
import '../utils/constants.dart';

/// -----------------------------------------------------------------------
/// FIRESTORE SERVICE
/// -----------------------------------------------------------------------
/// One class, one job: talk to Cloud Firestore. Every collection
/// (products, inventory, sales, pets, medicalRecords...) gets its CRUD
/// methods added here. Below, 'products' and 'inventory' are fully
/// implemented as the working example the documentation's
/// "CRUD OPERATIONS" section asks for. Copy this exact pattern for the
/// remaining 7 collections.
class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ============================================================
  // PRODUCTS — full CREATE / READ / UPDATE / DELETE example
  // ============================================================

  /// CREATE — adds a new product document.
  Future<void> addProduct(ProductModel product) async {
    await _db.collection(FirestoreCollections.products).add(product.toMap());
  }

  /// READ (real-time) — streams the product list, updating the UI
  /// automatically whenever Firestore data changes (no manual refresh).
  Stream<List<ProductModel>> streamProducts() {
    return _db.collection(FirestoreCollections.products).snapshots().map(
        (snapshot) =>
            snapshot.docs.map((doc) => ProductModel.fromDocument(doc)).toList());
  }

  /// READ (one-time) — useful for dropdowns / forms that don't need to
  /// stay live-updated.
  Future<List<ProductModel>> getProductsOnce() async {
    final snapshot = await _db.collection(FirestoreCollections.products).get();
    return snapshot.docs.map((doc) => ProductModel.fromDocument(doc)).toList();
  }

  /// UPDATE — overwrites specific fields on an existing product.
  Future<void> updateProduct(String productId, ProductModel product) async {
    await _db
        .collection(FirestoreCollections.products)
        .doc(productId)
        .update(product.toMap());
  }

  /// DELETE
  Future<void> deleteProduct(String productId) async {
    await _db.collection(FirestoreCollections.products).doc(productId).delete();
  }

  // ============================================================
  // INVENTORY — shows a query filtered by branch (multi-branch design)
  // ============================================================

  Future<void> addInventory(InventoryModel inventory) async {
    await _db
        .collection(FirestoreCollections.inventory)
        .add(inventory.toMap());
  }

  /// Filtering by branchId is how the "multi-branch" requirement in the
  /// documentation is implemented at the query level: Staff only ever
  /// see their own branch's stock, Admin can omit the filter to see all.
  Stream<List<InventoryModel>> streamInventoryByBranch(String branchId) {
    return _db
        .collection(FirestoreCollections.inventory)
        .where('branchId', isEqualTo: branchId)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => InventoryModel.fromDocument(doc)).toList());
  }

  Future<void> updateInventoryQuantity(
      String inventoryId, int newQuantity) async {
    await _db.collection(FirestoreCollections.inventory).doc(inventoryId).update({
      'quantity': newQuantity,
      'lastUpdated': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteInventory(String inventoryId) async {
    await _db.collection(FirestoreCollections.inventory).doc(inventoryId).delete();
  }

  // ============================================================
  // Add the same 4-method pattern below for: sales, services, pets,
  // medicalRecords, notification, branches, users (admin management).
  // The shape never changes — only the collection name and model class do.
  // ============================================================
}