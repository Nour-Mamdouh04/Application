import 'package:fpdart/fpdart.dart';
import 'package:velora/core/network/errors/failure.dart';
import 'package:velora/domain/models/categories_model.dart';

abstract class CategoriesRepo {
  Future<Either<Failure, CategoryResponse>> getCategories();
}