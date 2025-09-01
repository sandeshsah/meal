import 'package:dio/dio.dart';
import 'package:meal/feature/meal/search/data/model/meal_model.dart';

abstract class SearchRemoteDatasource {
  Future<List<MealModel>> searchMealByName(String name);
  Future<List<MealModel>> searchMealByLetter(String letter);
  Future<MealModel> getMealDetail(String id);
  Future<MealModel> getRandomMeal();
  Future<List<MealModel>> getMealByCategory(String category);
}
class SearchRemoteDatasourceImpl implements SearchRemoteDatasource{
  final Dio client;
  SearchRemoteDatasourceImpl({required this.client});

  @override
  Future<List<MealModel>> searchMealByName(String name)async{
    final response = await client.get('https://www.themealdb.com/api/json/v1/1/search.php?s=$name');

    if(response.statusCode ==200){
      final meals =response.data['meals'];
      //print('Meals Response:$meals');
      if(meals ==null || meals is! List) return[];
      return List<MealModel>.from(meals.map((m)=>MealModel.fromJson(m)));
      
    }else {
      throw Exception("Failed to Load meals by Name");
    }
  }


  @override
  Future<List<MealModel>> searchMealByLetter(String letter)async{
    final response =await client.get("https://www.themealdb.com/api/json/v1/1/search.php?f=$letter");
    if(response.statusCode ==200){
      final meals = response.data['meals'];
      return List<MealModel>.from(meals.map((m)=>MealModel.fromJson(m)));
    }else{
      throw Exception("Failed to load by letter");
    }
  }


  @override
  Future<MealModel> getMealDetail(String id)async{
    final response = await client.get("https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id");
    if(response.statusCode == 200){
      final meal = response.data['meals'][0];
      return MealModel.fromJson(meal);
    }else{
      throw Exception("failed to load meal details");
    }
  }

  Future<MealModel> getRandomMeal() async {
    final response = await client.get("https://www.themealdb.com/api/json/v1/1/random.php");
    if(response.statusCode == 200){
      final meal = response.data['meals'][0];
      return MealModel.fromJson(meal);

    }else{
      throw Exception("failed to load random meal");
    }
  }


  Future<List<MealModel>> getMealByCategory(String category) async{
    final response = await client.get("https://www.themealdb.com/api/json/v1/1/filter.php?i=$category");
    if(response.statusCode ==200){
      final meals =response.data['meals'];
      return List<MealModel>.from(meals.map((m)=> MealModel.fromJson(m)));
    }else{
      throw Exception("failed to load meal by category");
    }
  }
}