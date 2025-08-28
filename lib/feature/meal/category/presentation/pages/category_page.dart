import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:meal/feature/meal/category/data/datasources/meal_remote_datasource.dart';
import 'package:meal/feature/meal/category/data/repositories/meal_repository_impl.dart';
import 'package:meal/feature/meal/category/domain/usecase/get_all_category.dart';
import 'package:meal/feature/meal/category/presentation/cubit/category_cubit.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final dio = Dio();
        final datasource = MealRemoteDatasourceImpl(client: dio);
        final repository = MealRepositoryImpl(remoteDatasource: datasource);
        final usecase = GetAllCategories(repository);
        return CategoryCubit(usecase)..fetchCategories();
      },


      child: Scaffold(
        appBar: AppBar(title: const Text("Meal Categories")),
        body: BlocBuilder<CategoryCubit, CategoryState>(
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
                  );
                },
              );
            } else if (state is CategoryError) {
              return Center(child: Text("Error: ${state.message}"));
            }
            return const Center(child: Text("Press button to load categories"));
          },
        ),
      ),
    );
  }
}
