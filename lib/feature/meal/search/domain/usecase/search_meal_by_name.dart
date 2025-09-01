import 'package:meal/feature/meal/search/domain/entity/meal.dart';
import 'package:meal/feature/meal/search/domain/repositories/search_repository.dart';

class SearchMealByName {
  final SearchRepository repository;
  SearchMealByName(this.repository);

  Future<List<Meal>> call(String name) async{
    return await repository.searchMealByName(name);
  }

}