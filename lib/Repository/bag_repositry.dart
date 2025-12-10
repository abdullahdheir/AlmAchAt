import 'package:alma_chat/Model/bag_product.dart';
import 'package:alma_chat/Repository/base_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../Service/Config/urls.dart';
import '../Service/faileur.dart';
import '../Service/request.dart';
import '../Service/response_reader.dart';

class BagRepository extends BaseRepository{

  Future<Either<List<BagProduct?>, Failure>> fetchBagProducts({required String type}) async {
    final response = await all('$getBagProducts$type');
    final failure = ResponseReader.checkResponse(response);
    if (failure != null) {
      return Right(failure);
    }
    List<BagProduct?> list = [];
    for (var item in response!.data['data']) {
      // log(item.toString(),name: '(Bag-Repo)product in bag');
      BagProduct? bagProduct = BagProduct.fromJson(item);
      list.add(bagProduct);
    }
    return Left(list);
  }

  Future<Either<String, Failure>> sendProductFromBag(
      String productID, String receiverUId) async {
    FormData formData =
    FormData.fromMap({'product_id': productID, 'resever_id': receiverUId});
    var response =
    await ApiRequest.post(sendProductFromBagApi, formData, withAuth: true);
    Failure failure = Failure();
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode != 200) {
      failure =
          Failure(message: response.data['message'], type: FailureType.network);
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
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }
}