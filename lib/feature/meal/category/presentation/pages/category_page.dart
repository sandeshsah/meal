import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal/feature/meal/category/presentation/cubit/category_cubit.dart';
import 'package:meal/feature/meal/category/presentation/pages/category_meal_page.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return 


        Scaffold(
        appBar: AppBar(title: const Text("Meal Categories")),
        body: 
        BlocBuilder<CategoryCubit, CategoryState>(
          builder: (context, state) {
            if (state is CategoryLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CategoryLoaded) {
              return ListView.builder(
                itemCount: state.categories.length,
                itemBuilder: (context, index) {
                  final category = state.categories[index];

                  return ListTile(
                    leading: Image.network(category.thumbnail, width: 50),
                    title: Text(category.name),
                    subtitle: Text(
                      category.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis
                      ),
                      onTap: (){
                        Navigator.push(context,
                        MaterialPageRoute(builder: (_)=>
                        CategoryMealPage(categoryName: category.name)));
                      },
                  );
                },
              );
            } else if (state is CategoryError) {
              return Center(child: Text("Error: ${state.message}"));
            }
            return const Center(child: Text("Press button to load categories"));
          },
        ),
      );
  }
}
