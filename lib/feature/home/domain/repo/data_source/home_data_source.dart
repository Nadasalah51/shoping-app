import 'package:shopping_app/core/netWork/result_api.dart';
import 'package:shopping_app/feature/home/domain/entities/categories_entity.dart';
import 'package:shopping_app/feature/home/domain/entities/product_entity.dart';

abstract class HomeDataSource {
  Future<ResultAPI<List<CategroiesEntity>>> getCatogries();
  Future<ResultAPI<List<ProductsEntity>>> getProducts(); 
}