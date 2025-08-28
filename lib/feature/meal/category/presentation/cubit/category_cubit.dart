import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal/feature/meal/category/data/models/category_model.dart' show CategoryModel;
import 'package:meal/feature/meal/category/domain/usecase/get_all_category.dart';



part 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final GetAllCategories getAllCategories;

  CategoryCubit(this.getAllCategories) : super(CategoryInitial());

  Future<void> fetchCategories() async {
    emit(CategoryLoading());
    try {
      final categories = await getAllCategories();
      emit(CategoryLoaded(categories));
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }
}
