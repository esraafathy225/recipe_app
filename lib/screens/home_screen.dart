import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/recipe_cubit.dart';
import '../cubits/recipe_state.dart';
import '../data/models/recipe.dart';
import '../widgets/recipe_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [
                Color(0xFFE23E3E),
                Color(0xFFFF6B6B),
                Color(0xFFFFB3B3)
              ], begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(30),
                  bottomLeft: Radius.circular(30))),
        ),
        title: const Text(
          'Recipe App',
          style: TextStyle(
              color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocBuilder<RecipeCubit, RecipeState>(
        builder: (context, state) {
          if (state is RecipeLoading) {
            return const Center(
                child: CircularProgressIndicator(
              color: Color(0xFFE23E3E),
            ));
          } else if (state is RecipeError) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(child: Text(state.message)),
            );
          } else if (state is RecipeLoaded) {
            return ListView.builder(
                itemCount: state.recipes.length,
                itemBuilder: (context, index) {
                  return RecipeCard(
                    recipe: state.recipes[index],
                  );
                });
          } else {
            return const Center(child: Text('No Recipes Found'));
          }
        },
      ),
    );
  }
}
