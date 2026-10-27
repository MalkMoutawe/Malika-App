import 'package:malika/features/products/data/models/product_model.dart';

abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductSuccess extends ProductState {
  final List<ProductModel> products;

  ProductSuccess(this.products);
}

class ProductDeleteSuccess extends ProductState {}

class ProductError extends ProductState {
  final String message;

  ProductError(this.message);
}