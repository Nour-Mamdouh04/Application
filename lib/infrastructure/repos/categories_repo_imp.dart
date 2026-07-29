import 'package:fpdart/fpdart.dart';
import 'package:velora/core/network/errors/failure.dart';
import 'package:velora/domain/models/categories_model.dart';
import 'package:velora/domain/repos/categories_repo.dart';
import 'package:velora/infrastructure/data_source/abstraction/categories_data_source.dart';

class CategoriesRepoImpl implements CategoriesRepo {
  final CategoriesDataSource categoriesDataSource;

  CategoriesRepoImpl({
    required this.categoriesDataSource,
  });

  @override
  Future<Either<Failure, CategoryResponse>> getCategories() async {
    final result = await categoriesDataSource.getCategories();
    return result.fold(
      (failure) => Left(failure),

      (data) => Right(CategoryResponse.fromJson(data)),

    );
  }
}