import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ShopifyService {
  String get _storeDomain => dotenv.env['SHOPIFY_STORE_DOMAIN'] ?? '';
  String get _accessToken => dotenv.env['SHOPIFY_ACCESS_TOKEN'] ?? '';
  String get _apiVersion => dotenv.env['SHOPIFY_API_VERSION'] ?? '2023-10';

  Future<List<Map<String, dynamic>>> fetchProducts() async {
    if (_storeDomain.isEmpty || _accessToken.isEmpty) {
      throw Exception('Missing Shopify configuration.');
    }

    final uri = Uri.https(
      _storeDomain,
      '/admin/api/$_apiVersion/products.json',
    );

    final response = await http.get(
      uri,
      headers: {
        'X-Shopify-Access-Token': _accessToken,
      },
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to fetch products: ${response.statusCode}');
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic> || decoded['products'] is! List) {
      throw Exception('Unexpected response format.');
    }

    return (decoded['products'] as List).cast<Map<String, dynamic>>();
  }
}
