import 'package:meal/feature/meal/search/domain/entity/meal.dart';

class MealModel extends Meal{
  MealModel({
     required String id,
    required String name,
    required String category,
    required String area,
    required String instructions,
    required String thumbnail,
    }) : super(
      id: id,
      name: name,
      category: category,
      area: area,
      instruction: instructions,
      thumbnail: thumbnail,
    );

    factory MealModel.fromJson(Map<String, dynamic> json){
    return MealModel(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      category: json['strCategory'] ?? '',
      area: json['strArea'] ?? '',
      instructions: json['strInstructions'] ?? '',
      thumbnail: json['strMealThumb'] ?? '',
      );
      }
}