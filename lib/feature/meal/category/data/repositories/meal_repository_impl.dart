
import 'package:meal/feature/meal/category/data/datasources/meal_remote_datasource.dart';
import 'package:meal/feature/meal/category/data/models/category_model.dart';
import 'package:meal/feature/meal/category/domain/repositories/meal_repository.dart';

class MealRepositoryImpl extends MealRepository {
  final MealRemoteDatasource remoteDatasource;

  MealRepositoryImpl({
    required this.remoteDatasource
    });

  @override
  Future<List<CategoryModel>> getAllCategories(){
    return remoteDatasource.getAllCategories();
  }
}