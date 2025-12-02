import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:shopping_app/core/netWork/result_api.dart';
import 'package:shopping_app/feature/home/domain/entities/categories_entity.dart';
import 'package:shopping_app/feature/home/domain/entities/product_entity.dart';
import 'package:shopping_app/feature/home/domain/use_case/get_catogories_use_case.dart';
import 'package:shopping_app/feature/home/domain/use_case/get_product_use_case.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getCatogoriesUseCase, this._getProductUseCase)
    : super(HomeInitial());
  final GetCatogoriesUseCase _getCatogoriesUseCase;
  final GetProductUseCase _getProductUseCase;

  List<CategroiesEntity> listOfCatogries = [];
  List<ProductsEntity> listOFProducts = [];

  Future<void> getCategoties() async {
    emit(LoadingHome());
    final result = await _getCatogoriesUseCase.call();
    switch (result) {
      case SuccessApi<List<CategroiesEntity>>():
        listOfCatogries = result.data ?? [];
        emit(SuccessHome());
      case ErrorApi<List<CategroiesEntity>>():
        emit(ErrorHome(result.messageError));
    }
  }

  Future<void> getProducts() async {
    emit(LoadingHome());
    final result = await _getProductUseCase.call();
    switch (result) {
      case SuccessApi<List<ProductsEntity>>():
        listOFProducts = result.data ?? [];
        emit(SuccessHome());
      case ErrorApi<List<ProductsEntity>>():
        emit(ErrorHome(result.messageError));
    }
  }
}
