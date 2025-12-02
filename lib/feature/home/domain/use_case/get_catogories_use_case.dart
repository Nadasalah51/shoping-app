import 'package:shopping_app/core/netWork/result_api.dart';
import 'package:shopping_app/feature/home/data/repo/repo/home_repo_imp.dart';
import 'package:shopping_app/feature/home/domain/entities/categories_entity.dart';
import 'package:shopping_app/feature/home/domain/repo/repository/home_repo.dart';

class GetCatogoriesUseCase {
  GetCatogoriesUseCase(this._homeRepo);
  final HomeRepo _homeRepo;
  Future<ResultAPI<List<CategroiesEntity>>> call() async =>
      _homeRepo.getCatogries();
}

GetCatogoriesUseCase intjectableGetCategoriesUseCase() =>
    GetCatogoriesUseCase(injectableHomeRepo());
