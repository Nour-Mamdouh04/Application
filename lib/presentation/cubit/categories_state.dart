import 'package:velora/domain/models/categories_model.dart';

abstract class CategoriesState {}

class CategoriesInitial extends CategoriesState {}

class CategoriesLoadingState extends CategoriesState {}

class CategoriesSuccessState extends CategoriesState {
  final CategoryResponse response;
  CategoriesSuccessState({required this.response});
}

class CategoriesFailureState extends CategoriesState {
  final String message;
  CategoriesFailureState({required this.message});
}