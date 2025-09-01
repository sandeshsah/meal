import 'package:meal/feature/meal/search/domain/entity/meal.dart';

abstract class SearchRepository {
  Future<List<Meal>> searchMealByName(String name);
  Future<List<Meal>> searchMealByLetter(String letter);
  Future<Meal> getMealDetail(String id);
  Future<Meal> getRandomMeal();
}