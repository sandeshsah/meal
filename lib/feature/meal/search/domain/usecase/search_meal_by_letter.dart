import 'package:meal/feature/meal/search/domain/entity/meal.dart';
import 'package:meal/feature/meal/search/domain/repositories/search_repository.dart';

class SearchMealByLetter {
  late final SearchRepository repository;
  SearchMealByLetter(this.repository);

  Future<List<Meal>> call(String letter) async {
    return await repository.searchMealByLetter(letter);
  }
}