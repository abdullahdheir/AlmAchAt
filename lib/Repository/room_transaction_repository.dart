import 'package:alma_chat/Repository/base_repository.dart';
import 'package:alma_chat/Service/Config/urls.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/Service/request.dart';
import 'package:alma_chat/Service/response_reader.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../Model/room_transaction.dart';

class RoomTransactionRepository extends BaseRepository {
  Future<Either<List<RoomTransaction>, Failure>> getTransactions(
      {required String type, int? page, required String roomId}) async {
    Failure? failure = Failure();
    final Response? response;
    if (page != null) {
      response = await ApiRequest.get(
          '$getRoomTransactions/$roomId?type=$type&page=$page',
          withAuth: true);
          
    } else {
      response = await ApiRequest.get('$getRoomTransactions/$roomId?type=$type',
          withAuth: true);
         
    }

    failure = ResponseReader.checkResponse(response);
    if (failure != null) {
      return Right(failure);
    }
    List<RoomTransaction> list = [];
    for (var item in response?.data['data']['data']) {
     
      RoomTransaction trans = RoomTransaction.fromJson(item);
      list.add(trans);
    }
    return Left(list);
  }
}
