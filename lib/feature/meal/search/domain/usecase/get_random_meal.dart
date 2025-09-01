import 'package:meal/feature/meal/search/domain/entity/meal.dart';
import 'package:meal/feature/meal/search/domain/repositories/search_repository.dart';

class GetRandomMeal{
  final SearchRepository repository;
  GetRandomMeal(this.repository);

  Future<Meal> call() async {
    return await repository.getRandomMeal();
  }
}