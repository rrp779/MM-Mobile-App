import 'package:flutter/material.dart';

import '../services/shopify_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ShopifyService _service = ShopifyService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopify Products'),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _service.fetchProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Unable to load products. Check your Shopify credentials in .env.',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          final products = snapshot.data ?? [];
          if (products.isEmpty) {
            return const Center(child: Text('No products found.'));
          }
          return ListView.separated(
            itemCount: products.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final product = products[index];
              final name = product['name'] as String? ?? 'Unnamed';
              final price = product['price']?.toString() ?? 'N/A';
              final imageUrl = (product['images'] as List?)
                      ?.cast<Map<String, dynamic>>()
                      .firstWhere(
                        (image) => image['src'] != null,
                        orElse: () => {},
                      )
                      .cast<String, dynamic>()['src']
                  as String?;

              return ListTile(
                leading: imageUrl == null
                    ? const Icon(Icons.shopping_bag_outlined)
                    : CircleAvatar(backgroundImage: NetworkImage(imageUrl)),
                title: Text(name),
                subtitle: Text('Price: $price'),
              );
            },
          );
        },
      ),
    );
  }
}
