import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal/feature/meal/category/data/datasources/meal_remote_datasource.dart';
import 'package:meal/feature/meal/category/data/repositories/meal_repository_impl.dart';
import 'package:meal/feature/meal/category/domain/usecase/get_all_category.dart';
import 'package:meal/feature/meal/category/presentation/cubit/category_cubit.dart';
import 'package:meal/feature/meal/home_page.dart';
import 'package:meal/feature/meal/search/data/datasource/search_remote_datasource.dart';
import 'package:meal/feature/meal/search/data/repositories/search_repository_impl.dart';
import 'package:meal/feature/meal/search/domain/usecase/get_meal_details.dart';
import 'package:meal/feature/meal/search/domain/usecase/get_random_meal.dart';
import 'package:meal/feature/meal/search/domain/usecase/search_meal_by_letter.dart';
import 'package:meal/feature/meal/search/domain/usecase/search_meal_by_name.dart';
import 'package:meal/feature/meal/search/presentation/cubit/search_cubit.dart';

void main() {

  final dio = Dio();
  final datasource = MealRemoteDatasourceImpl(client: dio);
  final repository = MealRepositoryImpl(remoteDatasource: datasource);
  final getCategoriesUsecase = GetAllCategories(repository);

  final searchDatasource = SearchRemoteDatasourceImpl(client:dio);
  final searchRepository = SearchRepositoryImpl(searchDatasource);
  final searchByName = SearchMealByName(searchRepository);
  final searchByLetter = SearchMealByLetter(searchRepository);
  final getMealDetail = GetMealDetails(searchRepository);
  final getRandomMeal = GetRandomMeal(searchRepository);

   runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<SearchCubit>(
          create: (_) => SearchCubit(
            searchDatasource,
            searchMealByName: searchByName,
            searchMealByLetter: searchByLetter,
            getMealDetail: getMealDetail,
            getRandomMeal: getRandomMeal,
            
          ),
        ),
        BlocProvider<CategoryCubit>(
          create: (context){
            final cubit =CategoryCubit(getCategoriesUsecase, datasource);
            WidgetsBinding.instance.addPostFrameCallback((_){
              cubit.fetchCategories();
            });
            return cubit;
          },
          //create: (_) => CategoryCubit(getCategoriesUsecase)..fetchCategories(),
        ),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
      //CategoryPage(),
    );
  }
}
