import 'package:meal/feature/meal/search/domain/entity/meal.dart';
import 'package:meal/feature/meal/search/domain/repositories/search_repository.dart';

class GetMealDetails {
  final SearchRepository repository;
  GetMealDetails(this.repository);

  Future<Meal> call(String id) async {
    return await repository.getMealDetail(id);
  }
}