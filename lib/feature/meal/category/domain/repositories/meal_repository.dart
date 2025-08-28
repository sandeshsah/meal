import 'package:meal/feature/meal/category/data/models/category_model.dart';


abstract class MealRepository {
  Future<List<CategoryModel>> getAllCategories();
}