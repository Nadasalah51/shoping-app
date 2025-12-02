import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shopping_app/core/constants/app_apis.dart';
import 'package:shopping_app/core/netWork/result_api.dart';
import 'package:shopping_app/feature/home/data/model/categories_response_dto.dart';
import 'package:shopping_app/feature/home/data/model/product_responce_dto.dart';

class HomeApi {
  Future<ResultAPI<List<CategroiesResponseDto>>> getCatogries() async {
    try {
      Uri url = Uri.https(AppApis.baseUrl, AppApis.categoryUrl);
      var responce = await http.get(url);
      var responceBody = responce.body;
      List<dynamic> json = jsonDecode(responceBody);
      List<CategroiesResponseDto> listOfCategories = json
          .map((category) => CategroiesResponseDto.fromJson(category))
          .toList();
      return SuccessApi<List<CategroiesResponseDto>>(listOfCategories);
    } catch (e) {
      return ErrorApi<List<CategroiesResponseDto>>(e.toString());
    }
  }

  Future<ResultAPI<List<ProductsResponseDto>>> getProducts() async {
    try {
      Uri url = Uri.https(AppApis.baseUrl, AppApis.productUrl);
      var responce = await http.get(url);
      var responceBody = responce.body;
      List<dynamic> json = jsonDecode(responceBody);
      List<ProductsResponseDto> listOfProducts = json
          .map((product) => ProductsResponseDto.fromJson(product))
          .toList();
      return SuccessApi<List<ProductsResponseDto>>(listOfProducts);
    } catch (e) {
      return ErrorApi<List<ProductsResponseDto>>(e.toString());
    }
  }
}

HomeApi injectableHomeApi() => HomeApi();
