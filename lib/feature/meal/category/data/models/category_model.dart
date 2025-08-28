import 'package:meal/feature/meal/category/domain/entities/category.dart';

class CategoryModel extends Category {
  
  const CategoryModel({
    required String id,
    required String name,
    required String thumbnail,
    required String description,
  })
  : super(
    id: id,
    name: name,
    thumbnail: thumbnail,
    description: description,
    );


   factory CategoryModel.fromJson(Map<String, dynamic> json){
    return CategoryModel(
      id: json['idCategory']?? '',
      name: json['strCategory'] ?? '',
      thumbnail: json['strCategoryThumb'] ?? '',
      description: json["strCategoryDescription"] ?? '',
      
      );
   }
}