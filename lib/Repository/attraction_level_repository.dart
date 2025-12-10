import 'package:alma_chat/Model/attraction_level.dart';
import 'package:alma_chat/Repository/base_repository.dart';
import 'package:alma_chat/Service/Config/urls.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/Service/request.dart';
import 'package:alma_chat/Service/response_reader.dart';
import 'package:dartz/dartz.dart';

class AttractionLevelRepository extends BaseRepository {
  Future<Either<List<AttractionLevel?>, Failure>> levels() async {
    final response = await ApiRequest.get(attractionLevelsUrl, withAuth: true);
    log('fetching levels response');
    log('${response?.data}');
    final failure = ResponseReader.checkResponse(response);
    if (failure != null) {
      return Right(failure);
    }
    List<AttractionLevel?> list = [];
    for (var item in response!.data['data']) {
      AttractionLevel? attractionLevel = AttractionLevel.fromJson(item);
      list.add(attractionLevel);
    }
    return Left(list);
  }
}
