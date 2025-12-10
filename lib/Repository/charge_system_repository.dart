import 'package:alma_chat/Model/charging_amount.dart';
import 'package:alma_chat/Repository/base_repository.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:dartz/dartz.dart';

import '../Service/Config/urls.dart';
import '../Service/request.dart';

class ChargeSystemRepository extends BaseRepository {
  Future<Either<String, Failure>> chargeCoins(int amount, int uID) async {
    Failure failure = Failure();
    Map<String, int> map = {'amount': amount, 'user_id': uID};
    final response = await ApiRequest.post(chargeCoinsApi, map, withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      return const Left('success');
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<ChargingAmount?>, Failure>> getChargingAmount() async {
    Failure failure = Failure();
    final response = await ApiRequest.get(getChargingAmountApi, withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success' && response.data['data'] != []) {
      List<ChargingAmount?> res = [];
      for (var item in response.data['data']) {
        ChargingAmount chargingItem = ChargingAmount.fromJson(item);
        res.add(chargingItem);
      }
      return Left(res);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }
}
