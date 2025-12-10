import 'package:alma_chat/Model/room_cup.dart';
import 'package:alma_chat/Model/user_cup.dart';
import 'package:alma_chat/Repository/base_repository.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../Service/Config/urls.dart';
import '../Service/Debug/print.dart';
import '../Service/request.dart';

class CupRepository extends BaseRepository {
  static List<String> nameFilter = [
    'day',
    'week',
    'month',
  ];

  Future<Either<List<RoomCup?>, Failure>> getTopRoomsCup(
      {required int filterIndex}) async {
    Failure failure = Failure();
    final Response? response;

    response = await ApiRequest.get(
        '$getTopRoomsTrophy?order=${nameFilter[filterIndex]}',
        withAuth: true);

    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      List<RoomCup?> list = [];
      for (var item in response.data['data']) {
        RoomCup? room = RoomCup.fromJson(item);
        list.add(room);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<UserCup?>, Failure>> getTopUserCup(
      {required bool getHeroes, required int filterIndex}) async {
    Failure failure = Failure();
    final Response? response;

    if (getHeroes) {
      response = await ApiRequest.get(
          '$getTopHeroesTrophy?order=${nameFilter[filterIndex]}',
          withAuth: true);
    } else {
      response = await ApiRequest.get(
          '$getTopBeautyTrophy?order=${nameFilter[filterIndex]}',
          withAuth: true);
    }

    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      List<UserCup?> list = [];
      // log('user in trophy:');
      // Utils.printAll(response.data['data'].toString());
      for (var item in response.data['data']) {
        UserCup? user = UserCup.fromJson(item);
        list.add(user);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }
}
