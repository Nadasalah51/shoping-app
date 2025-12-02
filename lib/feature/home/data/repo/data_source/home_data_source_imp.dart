import 'package:shopping_app/core/netWork/result_api.dart';
import 'package:shopping_app/feature/home/data/api/home_api.dart';
import 'package:shopping_app/feature/home/data/model/categories_response_dto.dart';
import 'package:shopping_app/feature/home/data/model/product_responce_dto.dart';
import 'package:shopping_app/feature/home/domain/entities/categories_entity.dart';
import 'package:shopping_app/feature/home/domain/entities/product_entity.dart';
import 'package:shopping_app/feature/home/domain/repo/data_source/home_data_source.dart';

class HomeDataSourceImp implements HomeDataSource {
  HomeDataSourceImp(this._api);
  final HomeApi _api;
  @override
  Future<ResultAPI<List<CategroiesEntity>>> getCatogries() async {
    final result = await _api.getCatogries();
    switch (result) {
      case SuccessApi<List<CategroiesResponseDto>>():
        return SuccessApi<List<CategroiesEntity>>(
          result.data!.map((e) => e.toEntity()).toList(),
        );
      case ErrorApi<List<CategroiesResponseDto>>():
        return ErrorApi<List<CategroiesEntity>>(result.messageError);
    }
  }

  @override
  Future<ResultAPI<List<ProductsEntity>>> getProducts() async {
    final result = await _api.getProducts();
    switch (result) {
      case SuccessApi<List<ProductsResponseDto>>():
        return SuccessApi<List<ProductsEntity>>(
          result.data!.map((e) => e.toEntity()).toList(),
        );
      case ErrorApi<List<ProductsResponseDto>>():
        return ErrorApi<List<ProductsEntity>>(result.messageError);
    }
  }
}

HomeDataSource injectableHomeDataSource() =>
    HomeDataSourceImp(injectableHomeApi());
