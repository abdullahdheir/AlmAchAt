import 'dart:math';

import 'package:alma_chat/Model/mic_request.dart';
import 'package:alma_chat/Repository/base_repository.dart';
import 'package:alma_chat/Service/Config/urls.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/Service/request.dart';
import 'package:alma_chat/Service/response_reader.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../Model/room_transaction.dart';

class RoomMicsRequestsRepository extends BaseRepository {
  Future<Either<List<MicRequest>, Failure>> getMicRequests(
      { required int roomId}) async {
    Failure? failure = Failure();
    final Response? response;
 
      response = await ApiRequest.get(
          '$API_URL/room/$roomId/room-mic-requests',
          withAuth: true);
 

    failure = ResponseReader.checkResponse(response);
   
    if (failure != null) { print(failure.message);
      return Right(failure);

    }
    List<MicRequest> list = [];
    for (var item in response?.data['data']) {
       MicRequest mic = MicRequest.fromJson(item,null);
      list.add(mic);
    }
    return Left(list);
  }
}
