import 'package:shopping_app/core/netWork/result_api.dart';
import 'package:shopping_app/feature/home/data/repo/repo/home_repo_imp.dart';
import 'package:shopping_app/feature/home/domain/entities/product_entity.dart';
import 'package:shopping_app/feature/home/domain/repo/repository/home_repo.dart';

class GetProductUseCase {
  GetProductUseCase(this._homeRepo);
  final HomeRepo _homeRepo;
  Future<ResultAPI<List<ProductsEntity>>> call() async =>
      _homeRepo.getProducts();
}

GetProductUseCase injectableGetProductUseCase() =>
    GetProductUseCase(injectableHomeRepo());
