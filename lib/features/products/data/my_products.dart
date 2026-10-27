
import 'package:malika/features/products/data/models/product_model.dart';

class MyProducts {
  static List<ProductModel> products = [];

  static bool contains(ProductModel product) {
    return products.any((item) => item.id == product.id);
  }

  static void add(ProductModel product) {
    if (!contains(product)) {
      products.add(product);
    }
  }

  static void remove(ProductModel product) {
    products.removeWhere((item) => item.id == product.id);
  }
}
