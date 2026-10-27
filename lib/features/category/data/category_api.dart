import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:malika/features/category/data/models/category_model.dart';

class CategoryApi {
  String baseUrl = 'https://accessories-eshop.runasp.net';

  Future<List<CategoryModel>> getCategories(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/categories'),
      headers: {
        if (token.isNotEmpty) 'Authorization': 'Bearer $token',
      },
    );

    print('Categories Status: ${response.statusCode}');
    print('Categories Response: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      List<CategoryModel> categories = [];

      if (data is List) {
        for (var group in data) {
          if (group is Map<String, dynamic>) {
            if (group['categories'] is List) {
              for (var item in group['categories']) {
                categories.add(CategoryModel.fromJson(item));
              }
            } else if (group['id'] != null) {
              categories.add(CategoryModel.fromJson(group));
            }
          }
        }
      } else if (data is Map<String, dynamic>) {
        if (data['categories'] is List) {
          for (var item in data['categories']) {
            categories.add(CategoryModel.fromJson(item));
          }
        }
      }

      return categories;
    } else {
      throw Exception(
        'Failed to get categories: ${response.statusCode}\n${response.body}',
      );
    }
  }
}