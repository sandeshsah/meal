import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal/feature/meal/search/data/datasource/search_remote_datasource.dart';
import 'package:meal/feature/meal/search/domain/entity/meal.dart';
import 'package:meal/feature/meal/search/domain/usecase/get_meal_details.dart';
import 'package:meal/feature/meal/search/domain/usecase/get_random_meal.dart';
import 'package:meal/feature/meal/search/domain/usecase/search_meal_by_letter.dart';
import 'package:meal/feature/meal/search/domain/usecase/search_meal_by_name.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState>{
  final SearchMealByName searchMealByName;
  final SearchMealByLetter searchMealByLetter;
  final GetMealDetails getMealDetail;
  final GetRandomMeal getRandomMeal;
  final SearchRemoteDatasource remoteDatasource;

  SearchCubit(this.remoteDatasource, {
    required this.searchMealByName,
    required this.searchMealByLetter,
    required this.getMealDetail,
    required this.getRandomMeal,
  }) : super(SearchInitial());

  void searchMealName(String name) async{
    emit(SearchLoading());
    try{
      final meals =await searchMealByName.repository.searchMealByName(name);
      emit(SearchLoaded(meals));
    }catch(e){
      emit(SearchError(e.toString()));
    }
  }

  void resetSearch(){
    emit(SearchInitial());
  }

  void searchMealFirstLetter(String letter) async{
    emit(SearchLoading());
    try{
      final meals =await searchMealByLetter(letter);
      emit(SearchLoaded(meals));
    }catch(e){
      emit(SearchError(e.toString()));
    }
  }

  void fetchMealDetail(String id) async{
    emit(SearchLoading());
    try{
      final meal  = await getMealDetail(id);
      emit(MealDetailLoaded(meal));
    }catch(e){
      emit(SearchError(e.toString()));
    }
  }

  void fetchRandomMeal() async{
    emit(SearchLoading());
    try{
      final meal = await getRandomMeal();
      emit(MealDetailLoaded(meal));

    }catch(e){
      emit(SearchError(e.toString()));
    }
  }

void searchMealByCategory(String category) async{
  emit(SearchLoading());
  try{
    final meals = await remoteDatasource.getMealByCategory(category);
    emit(SearchLoaded(meals));
  }catch(e){
    emit(SearchError(e.toString()));
  }
}
}