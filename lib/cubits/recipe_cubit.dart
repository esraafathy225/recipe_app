import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled29/cubits/recipe_state.dart';
import 'package:untitled29/data/models/recipe.dart';

class RecipeCubit extends Cubit<RecipeState>{

  RecipeCubit() : super(RecipeInitial()){
    getRecipes();
  }


  void getRecipes() async {
    emit(RecipeLoading());
    try{
      final result = recipes;
      emit(RecipeLoaded(recipes: result));
    }catch(e){
      emit(RecipeError(message: e.toString()));
    }

  }

  final recipes = <Recipe>[Recipe(name: 'Classic Margherita Pizza', caloriesPerServing: 100, image: 'https://cdn.dummyjson.com/recipe-images/1.webp', rating: 4.5, ingredients: ["Pizza dough",
  "Tomato sauce",
  "Fresh mozzarella cheese",
  "Fresh basil leaves",
  "Olive oil",
  "Salt and pepper to taste"
  ])];
}