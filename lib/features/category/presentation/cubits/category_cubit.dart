import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:malika/features/category/data/category_api.dart';
import 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit() : super(CategoryInitial());

  CategoryApi categoryApi = CategoryApi();

  Future<void> getCategories(String token) async {
    emit(CategoryLoading());

    try {
      final categories = await categoryApi.getCategories(token);

      emit(CategorySuccess(categories));
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }
}