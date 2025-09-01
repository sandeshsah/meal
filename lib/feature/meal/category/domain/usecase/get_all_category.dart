import 'package:meal/feature/meal/category/data/models/category_model.dart';
import 'package:meal/feature/meal/category/domain/repositories/meal_repository.dart';

class GetAllCategories {
  final MealRepository repository;

  GetAllCategories(
    this.repository,
  );

  Future<List<CategoryModel>> call() async{
    return await repository.getAllCategories();
  }


}