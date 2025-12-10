import 'package:alma_chat/Model/room_type.dart';
import 'package:alma_chat/Repository/base_repository.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/exceptions/exception_handler.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/Service/request.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as di;
import 'package:get/get_utils/get_utils.dart';

import '../Model/country.dart';
import '../Model/room.dart';
import '../Model/room_gift_category.dart';
import '../Model/room_gifts.dart';
import '../Model/user.dart';
import '../Service/Config/urls.dart';
import '../Service/response_reader.dart';
import '../Service/util.dart';
import '../data/remote_data_sources/room_datasource.dart';

class RoomRepository extends BaseRepository {
  final RoomDataSource? source;
  RoomRepository({this.source});
  Future<Either<List<Room>, Failure>> getLiveRooms(
      {int? pageIdx, int? roomTypeId}) async {
    try {
      String url = '$roomsApi&page=${pageIdx ?? 1}';
      if (roomTypeId != null) {
        url += '&room_type=$roomTypeId';
      }
      log(url);
      final response = await source!.get(url);

      List<Room> list = [];
      for (var item in response['data']['data']) {
        Room room = Room.fromJson(item);
        list.add(room);
      }
      final first = list[0];
      if (pageIdx == null || pageIdx == 1) {
        list.removeAt(0);
      }
      list.sort(((a, b) => b.coins!.compareTo(a.coins!)));
      if (pageIdx == null || pageIdx == 1) list.insert(0, first);
      return Left(list);
    } catch (e, stacktrace) {
      return Right(ExceptionHandler.handle(e, stacktrace));
    }
  }

  Future<Either<List<Room?>, Failure>> getFollowingRooms({int? id}) async {
    Failure failure = Failure();
    final Response? response;
    if (id == null) {
      response = await ApiRequest.get(getFollowingRoomsApi, withAuth: true);
    } else {
      response = await ApiRequest.get('$getFollowingRoomsApi&room_type=$id',
          withAuth: true);
    }
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      List<Room?> list = [];
      for (var item in response.data['data']['data']) {
        Room? room = Room.fromJson(item);
        list.add(room);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<Room?>, Failure>> getRoomsByCountryId({int? id}) async {
    Failure failure = Failure();
    final response =
        await ApiRequest.get('$getRoomsByCountryIdApi$id', withAuth: true);

    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      List<Room?> list = [];
      for (var item in response.data['data']['data']) {
        Room? room = Room.fromJson(item);
        list.add(room);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<RoomType?>, Failure>> getRoomTypes() async {
    Failure failure = Failure();
    final response = await ApiRequest.get(roomTypesApi, withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      List<RoomType?> list = [];
      for (var item in response.data['data']) {
        RoomType? roomType = RoomType.fromJson(item);
        list.add(roomType);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<Country?>, Failure>> allCountries() async {
    final response = await ApiRequest.get(COUNTRIES);

    Failure? failure = ResponseReader.checkResponse(response);
    if (failure != null) {
      return Right(failure);
    }
    List<Country?> list = [];
    for (var item in response!.data['data']) {
      Country? country = Country.fromJson(item);
      if (country.id == 52 || country.id == 240 || country.id == 234) {
        continue;
      }
      list.add(country);
    }
    return Left(list);
  }

  Future<Either<String, Failure>> deleteRoom(int id) async {
    Failure failure = Failure();
    final response =
        await ApiRequest.delete('$deleteRoomApi$id', id, withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    } else if (response.statusCode == 200) {
      String res = 'delete room success';
      return Left(res);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<Room?, Failure>> getMyRoom() async {
    Failure failure = Failure();
    final response = await ApiRequest.get(getMyRoomApi, withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      var item = response.data['data'];
      Room? room = Room.fromJson(item);
      return Left(room);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<Room?, Failure>> createRoom(Room room) async {
    Failure failure = Failure();
    Map<String, dynamic> map = {
      'name': room.name,
      'type_id': room.type,
      'mics': room.mics,
      'live': room.live,
    };
    if (room.pinnedMessage != null) {
      map.addAll({'pinned_message': room.pinnedMessage});
    }
    if (room.welcomeMessage != null) {
      map.addAll({'welcome_message': room.welcomeMessage});
    }
    if (room.password != null) {
      map.addAll({'password': room.password});
    }
    if (room.image != null) {
      map.addAll({'image': await MultipartFile.fromFile(room.image!)});
    }
    if (room.cover != null) {
      map.addAll({'cover': await MultipartFile.fromFile(room.cover!)});
    }
    FormData formData = FormData.fromMap(map);
    final response =
        await ApiRequest.post(createRoomApi, formData, withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode == 200) {
      Room room = Room.fromJson(response.data['data']);
      return Left(room);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] != null
            ? (response.data['message'].toString().tr)
            : 'server error');
    return Right(failure);
  }

  Future<Either<Room?, Failure>> updateRoom(
      Room room, int id, bool newImage, bool newCover) async {

    Failure failure = Failure();
    Map<String, dynamic> map = {
      'name': room.name,
      'type_id': room.type,
      'mics': room.mics,
      'live': room.live,
    };
    log("newImage $newImage, image ${room.image}");
    if (room.pinnedMessage != null) {
      map.addAll({'pinned_message': room.pinnedMessage});
    }
    if (room.welcomeMessage != null) {
      map.addAll({'welcome_message': room.welcomeMessage});
    }
    if (room.password != null) {
      map.addAll({'password': room.password});
    }
    if (room.image != null && newImage) {
      map.addAll({'image': await MultipartFile.fromFile(room.image!)});
    }
    if (room.cover != null && newCover) {
      map.addAll({'cover': await MultipartFile.fromFile(room.cover!)});
    }
   
    FormData formData = FormData.fromMap(map);
     print(map["image"]);
    final response =
        await ApiRequest.post('$createRoomApi/$id', formData, withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode == 200) {
      Room room = Room.fromJson(response.data['data']);
      return Left(room);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<String, Failure>> followRoom(id) async {
    var response =
        await ApiRequest.post('$roomFollowApi/$id', null, withAuth: true);
    Failure failure = Failure();

    if (response == null) {
      failure = Failure(message: 'network error'.tr, type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode == 200) {
      // if (response.data['data'] != null) {
      String successMessage = 'تمت المتابعة'.tr;
      return Left(successMessage);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error'.tr);
    return Right(failure);
  }

  Future<Either<String, Failure>> unFollowRoom(id) async {
    var response =
        await ApiRequest.delete('$roomFollowApi/$id', null, withAuth: true);
    Failure failure = Failure();

    if (response == null) {
      failure = Failure(message: 'network error'.tr, type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode == 200) {
      // if (response.data['data'] != null) {
      String successMessage = 'تم إلغاء المتابعة'.tr;
      return Left(successMessage);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error'.tr);
    return Right(failure);
  }

  Future<Either<CountryStatistics?, Failure>> getCountryStatistics(
      int id) async {
    var response =
        await ApiRequest.get('$getCountryStatisticsApi/$id', withAuth: true);
    Failure failure = Failure();
    if (response == null) {
      failure = Failure(message: 'network error'.tr, type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode == 200) {
      CountryStatistics countryStatistics =
          CountryStatistics.fromJson(response.data['data']);
      return Left(countryStatistics);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<Room?, Failure>> searchRoomByUid(uid) async {
    var response = await ApiRequest.get('$getRoomByUidApi$uid', withAuth: true);
    Failure failure = Failure();

    if (response == null) {
      failure = Failure(message: 'network error'.tr, type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode == 200) {
      // if (response.data['data'] != null && !response.data['data'].isBlank) {
      if (response.data['data'] != null) {
        for (var room in response.data['data']) {
          Room res = Room.fromJson(room);
          return Left(res);
        }
      } else {
        failure = Failure(
            type: FailureType.response,
            message: response.data['message'] ?? 'no rooms'.tr);
        return Right(failure);
      }
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error'.tr);
    return Right(failure);
  }

  Future<Either<List<RoomGiftCategory?>, Failure>>
      getRoomGiftsCategories() async {
    Failure failure = Failure();
    final response =
        await ApiRequest.get(getRoomGiftsCategoriesApi, withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success' && response.data['data'] != []) {
      List<RoomGiftCategory?> res = [];
      for (var item in response.data['data']) {
        RoomGiftCategory categoryItem = RoomGiftCategory.fromJson(item);
        res.add(categoryItem);
      }
      return Left(res);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<RoomGifts?>, Failure>> getRoomGifts(
      {required int id}) async {
    Failure failure = Failure();
    final response =
        await ApiRequest.get(getRoomGiftsApi + id.toString(), withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success' && response.data['data'] != []) {
      List<RoomGifts?> res = [];
      for (var item in response.data['data']) {
        RoomGifts giftItem = RoomGifts.fromJson(item);
        res.add(giftItem);
      }
      return Left(res);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<String, Failure>> imageServerPath(
      {required String? filePath}) async {
    Failure failure = Failure();

    Map<String, dynamic> map = {};
    if (filePath != null) {
      map.addAll({'image': await di.MultipartFile.fromFile(filePath)});
    }
    di.FormData formData = di.FormData.fromMap(map);
    final response =
        await ApiRequest.post(postRoomImagePathApi, formData, withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success' && response.data['data'] != []) {
      String res = '';
      res = Utils.addStorageUrl(link: response.data['data']) ?? '';
      return Left(res);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<User?>, Failure>> getRoomBlackList(
      {required int roomId}) async {
    var response =
        await ApiRequest.get('$getRoomBlackListUrl/$roomId', withAuth: true);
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
      List<User?> list = [];
      for (var item in response.data['data']) {
        User? res = User.fromJson(item);
        list.add(res);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<User?>, Failure>> getRoomAdmins(
      {required int roomId}) async {
    var response =
        await ApiRequest.get('$getRoomAdminsUrl/$roomId', withAuth: true);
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
      List<User?> list = [];
      for (var item in response.data['data']) {
        User? res = User.fromJson(item);
        list.add(res);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }
}
