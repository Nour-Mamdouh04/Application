import 'package:fpdart/fpdart.dart';
import 'package:velora/core/network/api/api_consumer.dart';
import 'package:velora/core/network/api/endpoints.dart';
import 'package:velora/core/network/errors/failure.dart';
import 'package:velora/infrastructure/data_source/abstraction/categories_data_source.dart';

class CategoriesDataSourceImp implements CategoriesDataSource {
  final ApiConsumer apiConsumer;

  CategoriesDataSourceImp({
    required this.apiConsumer,
  });

  @override
  Future<Either<Failure, Map<String, dynamic>>> getCategories() async {
    try {
      final response = await apiConsumer.get(
        path: EndPoints.categories,
      );

      return response.fold(
        (failure) => Left(ServerFailure(msg: failure.msg)),
        (data) => Right(data),
      );
    } catch (e) {
      return Left(ServerFailure(msg: e.toString()));
    }
  }
}