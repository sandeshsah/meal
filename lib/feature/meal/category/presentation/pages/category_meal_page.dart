import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal/feature/meal/search/presentation/cubit/search_cubit.dart';
import 'package:meal/feature/meal/search/presentation/page/meal_detail_page.dart';


class CategoryMealPage extends StatelessWidget {
  final String categoryName;
  const CategoryMealPage({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    // Fetch meals for this category when page opens
    context.read<SearchCubit>().searchMealByCategory(categoryName);

    return Scaffold(
      appBar: AppBar(title: Text(categoryName)),
      body: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          if (state is SearchLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is SearchLoaded) {
            final meals = state.meals;
            if (meals.isEmpty) return const Center(child: Text("No meals found"));
            
            return ListView.builder(
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];
                return ListTile(
                  leading: Image.network(meal.thumbnail, width: 50, fit: BoxFit.cover),
                  title: Text(meal.name),
                  subtitle: Text(meal.category),
                  onTap: () {
                    // Navigate to MealDetailPage
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MealDetailPage(mealId: meal.id),
                      ),
                    );
                  },
                );
              },
            );
          } else if (state is SearchError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text("Loading..."));
        },
      ),
    );
  }
}
