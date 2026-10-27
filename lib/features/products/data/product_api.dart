import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:malika/features/products/data/models/product_model.dart';

class ProductApi {
  String baseUrl = 'https://accessories-eshop.runasp.net';

  Future<List<ProductModel>> getProducts({
    String? category,
  }) async {
    List<ProductModel> allProducts = [];

    int page = 1;
    bool hasNextPage = true;

    while (hasNextPage) {
      final request = http.Request(
        'GET',
        Uri.parse('$baseUrl/api/products'),
      );

      request.headers['Content-Type'] = 'application/json';

      request.body = jsonEncode({
        'page': page,
        'pageSize': 20,
        'category': category,
      });

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        final List items = data['items'] ?? [];

        for (var item in items) {
          allProducts.add(ProductModel.fromJson(item));
        }

        hasNextPage = data['hasNextPage'] == true;

        page++;
      } else {
        throw Exception(
          'Failed to get products: ${response.statusCode}',
        );
      }
    }

    return allProducts;
  }

  Future<void> deleteProduct(String id, String token) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/products/$id'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to delete product: ${response.statusCode}',
      );
    }
  }
}