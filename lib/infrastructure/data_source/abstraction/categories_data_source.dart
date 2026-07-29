import 'package:fpdart/fpdart.dart';
import 'package:velora/core/network/errors/failure.dart';

abstract class CategoriesDataSource {
  Future<Either<Failure, Map<String, dynamic>>> getCategories();
}