import 'package:dio/dio.dart';
import 'package:meal/feature/meal/category/data/models/category_model.dart';


abstract class MealRemoteDatasource {
  Future<List<CategoryModel>> getAllCategories();

  }

class MealRemoteDatasourceImpl implements MealRemoteDatasource {
  final Dio client;

  MealRemoteDatasourceImpl({
    required this.client,
  });


  Future<List<CategoryModel>> getAllCategories() async {
    final response = await client.get("https://www.themealdb.com/api/json/v1/1/categories.php");
    final data = response.data['categories'] as List;
    return data.map((json) => CategoryModel.fromJson(json)).toList();
  }

  // Future<List<CategoryModel>> getAllCategory() async{
  //   try{
  //   final response = await client.get("www.themealdb.com/api/json/v1/1/categories.php");

  //   if(response.statusCode == 200){
  //   final List data = response.data['categories'];
  //   return data.map((category)=> CategoryModel.fromJson((category))).toList();
  //   }else {
  //     throw Exception("failed to fetch categories");
  //   }
  // }catch (e){
  //   throw Exception("Error: $e");
  // }


}