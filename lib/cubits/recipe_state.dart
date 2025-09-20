
import 'package:flutter/cupertino.dart';
import 'package:untitled29/data/models/recipe.dart';

@immutable
abstract class RecipeState{}

class RecipeInitial extends RecipeState {}

class RecipeLoading extends RecipeState {}

class RecipeLoaded extends RecipeState{
  final List<Recipe> recipes;
  RecipeLoaded({required this.recipes});
}

class RecipeError extends RecipeState{
  final String message;
  RecipeError({required this.message});
}



