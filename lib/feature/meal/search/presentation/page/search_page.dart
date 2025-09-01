import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal/feature/meal/category/presentation/cubit/category_cubit.dart';
import 'package:meal/feature/meal/category/presentation/pages/category_page.dart';
import 'package:meal/feature/meal/search/presentation/cubit/search_cubit.dart';
import 'package:meal/feature/meal/search/presentation/page/meal_detail_page.dart';


class SearchPage extends StatefulWidget {

  SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController controller = TextEditingController();
  Timer? _debounce;

  @override
  void dispose(){
    _debounce?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    final searchCubit =context.read<SearchCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Meal"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // Search bar
            TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: "Search",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  
                  onPressed: () {
                    final query = controller.text.trim();
                    if (query.isNotEmpty) {
                      searchCubit.searchMealName(query);
                      //context.read<SearchCubit>().searchMealName(query);
                    
                    }else{
                      searchCubit.resetSearch();
                      //context.read<SearchCubit>().resetSearch();
                    }
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (value) {
                if(_debounce?.isActive ?? false)_debounce!.cancel();
                _debounce =Timer(Duration(milliseconds: 500), (){
                  final query =value.trim();
                  if(query.isNotEmpty){
                    searchCubit.searchMealName(query);
                  }else{
                    searchCubit.resetSearch();
                  }
                });
              },
              // onChanged: (value) {
              //   final query =value.trim();
              //   if(query.isNotEmpty){
              //     context.read<SearchCubit>().searchMealByLetter(query);
              //   }else{
              //     context.read<SearchCubit>().resetSearch();
              //   }
              // },

              
            ),
            const SizedBox(height: 20),

            // Main content
            Expanded(
              child: BlocBuilder<SearchCubit, SearchState>(
                builder: (context, state) {
                  if (state is SearchLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is SearchLoaded) {
                    if (state.meals.isEmpty) {
                      return const Center(child: Text("No meals found"));
                    }
                    return ListView.builder(
                      itemCount: state.meals.length,
                      itemBuilder: (context, index) {
                        final meal = state.meals[index];
                        return ListTile(
                          leading: Image.network(
                            meal.thumbnail,
                            width: 60,
                            fit: BoxFit.cover,
                          ),
                          title: Text(meal.name),
                          subtitle: Text(meal.category),
                          onTap: () {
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

                  return BlocBuilder<CategoryCubit, CategoryState>(
                    builder: (context, catState) {
                      if (catState is CategoryLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (catState is CategoryLoaded) {
                        return Column(
                          children: [
                            const SizedBox(height: 50),
                            // const Icon(Icons.search, size: 80, color: Colors.grey),
                            // const SizedBox(height: 20),
                            // const Text("Search for meals", style: TextStyle(fontSize: 18)),
                            // const SizedBox(height: 20),

                            Expanded(
                              child: GridView.builder(
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 3,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                ),
                                itemCount: catState.categories.length,
                                itemBuilder: (context, index) {
                                  final category = catState.categories[index];
                                  
                                  return GestureDetector(
                                    onTap: () {

                                      Navigator.push(context,
                                        MaterialPageRoute(builder: (_)=>
                                        CategoryPage()));
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: Colors.orange.shade100,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(category.name, style: const TextStyle(fontSize: 16)),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        );
                      } else {
                        return const Center(child: Text("No categories found"));
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
