import 'dart:ffi';

import 'package:hungry/core/network/api_services.dart';
import 'package:hungry/features/home/data/models/product_model.dart';
import 'package:hungry/features/home/data/models/topping_model.dart';

class ProductRepo {
  final ApiServices _apiService = ApiServices();

  /// get products
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await _apiService.get('/products');
      return (response['data'] as List)
          .map((product) => ProductModel.fromJson(product))
          .toList();
    } catch (e) {
      print(e.toString());
      return [];
    }
  }

  /// get Toppings
  Future<List<ToppingModel>> getToppings() async {
    try {
      final response = await _apiService.get('/toppings');
      return (response['data'] as List)
          .map((topping) => ToppingModel.fromJson(topping))
          .toList();
    } catch (e) {
      print(e.toString());
      return [];
    }
  }

  /// get Options
  Future<List<ToppingModel>> getOptions() async {
    try {
      final response = await _apiService.get('/side-options');
      return (response['data'] as List)
          .map((topping) => ToppingModel.fromJson(topping))
          .toList();
    } catch (e) {
      print(e.toString());
      return [];
    }
  }

  /// search
  Future<List<ToppingModel>> search() async {
    try {
      // final response = await _apiService.get('/side-options');
      // return (response['data'] as List)
      //     .map((topping) => ToppingModel.fromJson(topping))
      //     .toList();
      /// we Do it in the ui because the APi is very slow
      ///
      return [];
    } catch (e) {
      print(e.toString());
      return [];
    }
  }
  ///  history
  Future<List<ToppingModel>> getLastOrders() async {
    try {
       /// not in the Api but a Can do it easily Don't Worry
      return [] ;
    } catch (e) {
      // print(e.toString());
      return [];
    }
  }
}
