import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:malika/features/products/data/product_api.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitial());

  ProductApi productApi = ProductApi();

  Future<void> getProducts({String? category}) async {
    emit(ProductLoading());

    try {
      final products = await productApi.getProducts(
        category: category,
      );

      emit(ProductSuccess(products));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }

  Future<void> deleteProduct(String id, String token) async {
    emit(ProductLoading());

    try {
      await productApi.deleteProduct(id, token);

      emit(ProductDeleteSuccess());
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}