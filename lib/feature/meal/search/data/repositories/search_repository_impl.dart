import 'package:meal/feature/meal/search/data/datasource/search_remote_datasource.dart';
import 'package:meal/feature/meal/search/domain/entity/meal.dart';
import 'package:meal/feature/meal/search/domain/repositories/search_repository.dart';

class SearchRepositoryImpl extends SearchRepository{
  final SearchRemoteDatasource remoteDatasource;
  SearchRepositoryImpl(this.remoteDatasource);

  @override
  Future<List<Meal>> searchMealByName(String name){
    return remoteDatasource.searchMealByName(name);
  }
  
  @override
  Future<List<Meal>> searchMealByLetter(String letter){
    return remoteDatasource.searchMealByLetter(letter);
  }

  @override
  Future <Meal> getMealDetail(String id){
    return remoteDatasource.getMealDetail(id);
  }

  @override
  Future <Meal> getRandomMeal(){
    return remoteDatasource.getRandomMeal();
  }
}