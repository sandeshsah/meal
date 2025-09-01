import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/search_cubit.dart';

class MealDetailPage extends StatelessWidget {
  final String mealId;
  const MealDetailPage({Key? key, required this.mealId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // When page opens, fetch meal detail
    context.read<SearchCubit>().fetchMealDetail(mealId);

    return Scaffold(
      appBar: AppBar(title: Text("Meal Detail")),
      body: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          if (state is SearchLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MealDetailLoaded) {
            final meal = state.meal;
            //print('Meal data:$meal');
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(meal.thumbnail),
                  const SizedBox(height: 12),
                  Text(meal.name,
                      style:
                          const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  Text("Category: ${meal.category}"),
                  Text("Area: ${meal.area}"),
                  const SizedBox(height: 12),
                  Text("Instructions",
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(meal.instruction),
                ],
              ),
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
