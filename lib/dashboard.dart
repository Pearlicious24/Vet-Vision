import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vet_vision/models/product_model.dart';
import 'package:vet_vision/providers/product_provider.dart';
import '../../providers/auth_provider.dart';
import '../../routes/app_routes.dart';

/// Administrator dashboard per the documentation: "Monitors dashboards,
/// KPIs, branch performance, reports, and forecasting." This scaffold
/// demonstrates the products CRUD wired to the live Firestore stream.
class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  @override
  void initState() {
    super.initState();
    // Start listening to the products stream once, when this screen loads.
    context.read<ProductProvider>().listenToProducts();
  }

  void _showAddProductDialog() {
    final nameController = TextEditingController();
    final priceController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add Product'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Product Name')),
            TextField(
              controller: priceController,
              decoration: const InputDecoration(labelText: 'Unit Price'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              final product = ProductModel(
                productId: '', // Firestore auto-generates this on add()
                productName: nameController.text.trim(),
                category: 'General',
                description: '',
                unitPrice: double.tryParse(priceController.text) ?? 0,
              );
              await context.read<ProductProvider>().addProduct(product);
              // ignore: use_build_context_synchronously
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final productProvider = context.watch<ProductProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Admin — Welcome ${authProvider.currentUser?.firstName ?? ''}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authProvider.logout();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, AppRoutes.login);
              }
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddProductDialog,
        child: const Icon(Icons.add),
      ),
      body: productProvider.products.isEmpty
          ? const Center(child: Text('No products yet. Tap + to add one.'))
          : ListView.builder(
              itemCount: productProvider.products.length,
              itemBuilder: (context, index) {
                final product = productProvider.products[index];
                return ListTile(
                  title: Text(product.productName),
                  subtitle: Text('₱${product.unitPrice.toStringAsFixed(2)}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => productProvider.deleteProduct(product.productId),
                  ),
                );
              },
            ),
    );
  }
}