import 'package:alma_chat/Model/store_category.dart';
import 'package:alma_chat/Model/store_product.dart';
import 'package:alma_chat/Repository/base_repository.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/Service/response_reader.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../Service/Config/urls.dart';
import '../Service/request.dart';

class StoreRepository extends BaseRepository {
  Future<Either<List<StoreCategory?>, Failure>> fetchAll() async {
    final response = await all(fetchStoreCategoriesApi);
    final failure = ResponseReader.checkResponse(response);
    if (failure != null) {
      return Right(failure);
    }
    List<StoreCategory?> list = [];
    for (var item in response!.data['data']) {
      StoreCategory? cate = StoreCategory.fromJson(item);
      list.add(cate);
    }
    return Left(list);
  }

  Future<Either<List<StoreProduct?>, Failure>> fetchProducts(categoryId) async {
    final response = await all('$fetchProductsApi$categoryId');
    final failure = ResponseReader.checkResponse(response);
    if (failure != null) {
      return Right(failure);
    }
    List<StoreProduct?> list = [];
    for (var item in response!.data['data']) {
      StoreProduct? product = StoreProduct.fromJson(item);
      list.add(product);
    }
    return Left(list);
  }

  Future<Either<List<StoreProduct?>, Failure>> fetchProductsByType(categoryType) async {
    final response = await all('$fetchProductsByTypeApi$categoryType');
    final failure = ResponseReader.checkResponse(response);
    if (failure != null) {
      return Right(failure);
    }
    List<StoreProduct?> list = [];
    for (var item in response!.data['data']) {
      StoreProduct? product = StoreProduct.fromJson(item);
      list.add(product);
    }
    return Left(list);
  }

  // Future<Either<List<OrderProduct?>, Failure>> fetchOrders(categoryId) async {
  //   final response = await all('$API_URL/orders?category=$categoryId');
  //   final failure = ResponseReader.checkResponse(response);
  //   if (failure != null) {
  //     return Right(failure);
  //   }
  //   List<OrderProduct?> list = [];
  //   for (var item in response!.data['data']) {
  //     log(item.toString(), name: 'product in bag');
  //     OrderProduct? product = OrderProduct.fromJson(item);
  //     list.add(product);
  //   }
  //   return Left(list);
  // }

  Future<Either<String, Failure>> sendProduct(int id, int userId) async {
    var response = await ApiRequest.post(buyProductApi, {'product_id': id, 'user_id': userId}, withAuth: true);
    Failure failure = Failure();
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode != 200) {
      failure = Failure(message: response.data['message'], type: FailureType.network);
      return Right(failure);
    }

    if (response.data['status'] == 1 || response.data['status'] == 'success') {
      String res = response.data['status'];
      return Left(res);
    }
    if (response.data['status'] == 0) {
      Failure(message: response.data['message'], type: FailureType.network);
      return Right(failure);
    }
    failure = Failure(type: FailureType.response, message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<String, Failure>> buyProduct(int id) async {
    var response = await ApiRequest.post(buyProductApi, {'product_id': id}, withAuth: true);
    Failure failure = Failure();
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode != 200) {
      failure = Failure(message: response.data['message'], type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 1 || response.data['status'] == 'success') {
      String res = response.data['status'];
      return Left(res);
    }
    if (response.data['status'] == 0) {
      Failure(message: response.data['message'], type: FailureType.network);
      return Right(failure);
    }
    failure = Failure(type: FailureType.response, message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<String, Failure>> wearProductFromBag(String productBagId) async {
    FormData formData = FormData.fromMap({'product_id': productBagId, 'status': 1});
    var response = await ApiRequest.post(wearProductFromBagApi, formData, withAuth: true);
    Failure failure = Failure();
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode != 200) {
      failure = Failure(message: response.data['message'], type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      String res = response.data['status'];
      return Left(res);
    }
    if (response.data['status'] == 0) {
      Failure(message: response.data['message'], type: FailureType.network);
      return Right(failure);
    }
    failure = Failure(type: FailureType.response, message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<String, Failure>> unActiveProductFromBag(String productBagId) async {
    var response = await ApiRequest.delete('$unActiveProductFromBagApi/$productBagId', null, withAuth: true);
    Failure failure = Failure();
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode != 200) {
      failure = Failure(message: response.data['message'], type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      String res = response.data['status'];
      return Left(res);
    }
    if (response.data['status'] == 0) {
      Failure(message: response.data['message'], type: FailureType.network);
      return Right(failure);
    }
    failure = Failure(type: FailureType.response, message: response.data['message'] ?? 'server error');
    return Right(failure);
  }
}
