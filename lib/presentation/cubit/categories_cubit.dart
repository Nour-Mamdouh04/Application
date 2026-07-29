import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:velora/app/contracts/categories_use_case.dart';
import 'package:velora/presentation/cubit/categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit({required this.categoriesUseCase}) : super(CategoriesInitial());

  final CategoriesUseCase categoriesUseCase;

  Future<void> getCategories() async {
    emit(CategoriesLoadingState());
    final response = await categoriesUseCase.call();

    response.fold(
      (failure) {
        emit(CategoriesFailureState(message: failure.msg));
      },
      (data) {
        emit(CategoriesSuccessState(response: data));
      },
    );
  }
}
