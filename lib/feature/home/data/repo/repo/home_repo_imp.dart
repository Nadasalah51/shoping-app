import 'package:shopping_app/core/netWork/result_api.dart';
import 'package:shopping_app/feature/home/data/repo/data_source/home_data_source_imp.dart';
import 'package:shopping_app/feature/home/domain/entities/categories_entity.dart';
import 'package:shopping_app/feature/home/domain/entities/product_entity.dart';
import 'package:shopping_app/feature/home/domain/repo/data_source/home_data_source.dart';
import 'package:shopping_app/feature/home/domain/repo/repository/home_repo.dart';

class HomeRepoImp implements HomeRepo {
  HomeRepoImp(this._dataSource);
  final HomeDataSource _dataSource;

  @override
  Future<ResultAPI<List<CategroiesEntity>>> getCatogries() =>
      _dataSource.getCatogries();

  @override
  Future<ResultAPI<List<ProductsEntity>>> getProducts() =>
      _dataSource.getProducts();
}

HomeRepo injectableHomeRepo() => HomeRepoImp(injectableHomeDataSource());
