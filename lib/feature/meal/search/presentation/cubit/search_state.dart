part of 'search_cubit.dart';

abstract class SearchState {}
class SearchInitial extends SearchState{}
class SearchLoading extends SearchState{}

class SearchLoaded extends SearchState {
  final List<Meal> meals;
  SearchLoaded(this.meals);
}

class MealDetailLoaded extends SearchState {
  final Meal meal;
  MealDetailLoaded(this.meal);
}

class SearchError extends SearchState {
  final String message;
  SearchError(this.message);
}