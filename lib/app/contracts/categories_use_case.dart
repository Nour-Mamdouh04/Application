import 'package:fpdart/fpdart.dart';
import 'package:velora/core/network/errors/failure.dart';
import 'package:velora/domain/models/categories_model.dart';
import 'package:velora/domain/repos/categories_repo.dart';


class CategoriesUseCase {
  final CategoriesRepo categoriesRepo;

  CategoriesUseCase({
    required this.categoriesRepo,
  });

  Future<Either<Failure, CategoryResponse>> call() async {
    return await categoriesRepo.getCategories();
  }
}