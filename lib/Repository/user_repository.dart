import 'package:alma_chat/Model/frequent_gifts.dart';
import 'package:alma_chat/Model/friends.dart';
import 'package:alma_chat/Model/notification.dart';
import 'package:alma_chat/Model/store_product.dart';
import 'package:alma_chat/Model/user_settings.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/data/remote_data_sources/user_datasource.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' as di;
import 'package:get/get.dart';

import '../Model/adds_banner.dart';
import '../Model/bag_product.dart';
import '../Model/blocked_user.dart';
import '../Model/full_profile.dart';
import '../Model/room.dart';
import '../Model/search_user.dart';
import '../Model/user.dart';
import '../Service/Config/urls.dart';
import '../Service/Debug/print.dart';
import '../Service/faileur.dart';
import '../Service/request.dart';
import 'base_repository.dart';

class UserRepository extends BaseRepository {
  final UserDataSource? datasource;
  UserRepository({this.datasource});
  Future<Either<User?, Failure>> updateUser(
      User user, bool newProfile, bool newCover) async {
    Failure failure = Failure();
    Map<String, dynamic> map = {
      'bio': user.bio,
      'phone': user.phone,
      'birth': user.birth,
      'country_id': user.countryId,
      'gender': user.gender,
      'first_name': user.firstName,
      'last_name': user.lastName,
    };
    if (user.profileImage != null && newProfile) {
      map.addAll({
        'profile_image': await di.MultipartFile.fromFile(user.profileImage!)
      });
    }
    if (user.coverImage != null && newCover) {
      map.addAll(
          {'cover_image': await di.MultipartFile.fromFile(user.coverImage!)});
    }
    di.FormData formData = di.FormData.fromMap(map);
    final response = await ApiRequest.post(userApi, withAuth: true, formData);
    if (response == null) {
      failure = Failure(message: 'network error'.tr, type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode == 200) {
      log("responseUpdate:\n ${response.data['data']}");
      AppController appController = Get.find<AppController>();
      User? res = User.fromJson(response.data['data']);
      if (res.countryId != null) {
        for (var item in appController.allCountries) {
          if (item?.id == res.countryId) {
            res.country = item;
          }
        }
      }
      return Left(res);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error'.tr);
    return Right(failure);
  }

  Future<Either<List<Friends?>, Failure>> getFollowersAndFollows(
      {required FriendType reqType}) async {
    Failure failure = Failure();
    final di.Response? response;
    if (reqType == FriendType.follower) {
      response = await ApiRequest.get(followersUserApi, withAuth: true);
    } else if (reqType == FriendType.follow) {
      response = await ApiRequest.get(getFollowsUserApi, withAuth: true);
    } else {
      response = await ApiRequest.get(getVisitorsApi, withAuth: true);
    }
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
      List<Friends?> list = [];
      for (var item in response.data['data']) {
        // log('response FollowersFollows:$item');
        Friends? followers = Friends(friendType: reqType);
        followers.fromJson(item);
        list.add(followers);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<FullProfile, Failure>> getUserByID(id) async {
    var response = await ApiRequest.get('$userApi/$id', withAuth: true);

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
      FullProfile fullProfile = FullProfile.fromJson(response.data['data']);
     
      
      return Left(fullProfile);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<String, Failure>> followUser(id) async {
    var response =
        await ApiRequest.post('$followersUserApi/$id', null, withAuth: true);
    Failure failure = Failure();

    if (response == null) {
      failure = Failure(message: 'network error'.tr, type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode == 200) {
      String successMessage = 'تمت المتابعة'.tr;
      return Left(successMessage);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error'.tr);
    return Right(failure);
  }

  Future<Either<String, Failure>> unFollowUser(id) async {
    var response =
        await ApiRequest.delete('$followersUserApi/$id', null, withAuth: true);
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

  Future<Either<List<int?>, Failure>> getMyFollowedRoomsId() async {
    var response = await ApiRequest.get(getMyFollowedRoomIdApi, withAuth: true);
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
      List<int?> list = [];
      for (var item in response.data['data']) {
        int? res = item['room_id'];
        list.add(res);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<User?>, Failure>> getUserBlackList() async {
    var response = await ApiRequest.get(blackListApi, withAuth: true);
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

  Future<Either<String, Failure>> unblockUser(int id) async {
    var response =
        await ApiRequest.delete('$blackListApi/$id', null, withAuth: true);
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
      String res = 'delete room success';
      return Left(res);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<BlockedUser?, Failure>> blockUser(int id) async {
    var response = await ApiRequest.post(
        blackListApi, {'user_id': id.toString()},
        withAuth: true);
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
      BlockedUser? res = BlockedUser.fromJson(response.data['data']);
      return Left(res);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<SearchUser, Failure>> searchById(String uid) async {
    var response = await ApiRequest.get('$searchByIdApi$uid', withAuth: true);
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
      List<User?> user = [];
      for (var item in response.data['data']['users']) {
        User? res = User.fromJson(item);
        user.add(res);
      }
      List<Room?> room = [];
      for (var item in response.data['data']['rooms']) {
        Room? res = Room.fromJson(item);
        room.add(res);
      }
      SearchUser searchUser = SearchUser(rooms: room, users: user);
      return Left(searchUser);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<Notification?>, Failure>> fetchNotifications() async {
    var response =
        await ApiRequest.get('$getNotificationsApi?type=admin', withAuth: true);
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
      List<Notification?> list = [];
      for (var item in response.data['data']) {
        Notification? res = Notification.fromJson(item);
        list.add(res);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }
Future<Either<List<Notification?>, Failure>> sendNotification(Map data) async {
    var response =
        await ApiRequest.post('$getNotificationsApi?type=admin',data, withAuth: true);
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
     
     log(response.data);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }
  Future<Either<String, Failure>> readNotifications(List<int> ids) async {
    var response = await ApiRequest.post(
        readNotificationsApi, {'notifications': ids},
        withAuth: true);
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
      String res = 'read notifications successfully';
      return Left(res);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<Notification?>, Failure>> fetchSystemMessages() async {
    var response = await ApiRequest.get('$getNotificationsApi?type=system',
        withAuth: true);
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
      List<Notification?> list = [];
      for (var item in response.data['data']) {
        Notification? res = Notification.fromJson(item);
        list.add(res);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<User, Failure>> exchangeCoinsByDiamonds(int diamonds) async {
    var response = await ApiRequest.post(
        diamondsConvertApi, {'diamonds': diamonds},
        withAuth: true);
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
      User user = User.fromJson(response.data['data']);
      return Left(user);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<UserSetting?>, Failure>> getUserSettings(int id) async {
    var response =
        await ApiRequest.get('$getUserSettingsApi$id', withAuth: true);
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
      List<UserSetting?> list = [];
      for (var item in response.data['data']) {
        UserSetting? res = UserSetting.fromJson(item);
        list.add(res);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<FrequentGifts?>, Failure>> getUserGifts(int id) async {
    var response = await ApiRequest.get('$getUserGiftsApi$id', withAuth: true);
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
    if (response.data['status'] == 'success' && response.data['data'] != []) {
      List<FrequentGifts?> list = [];
      for (var item in response.data['data']) {
        FrequentGifts? res = FrequentGifts.fromJson(item);
        list.add(res);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<AddsBanner?>, Failure>> fetchAddsBanner() async {
    var response = await ApiRequest.get(getAddsBannerUrl, withAuth: true);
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
      List<AddsBanner?> list = [];
      for (var item in response.data['data']) {
        AddsBanner? res = AddsBanner.fromJson(item);
        list.add(res);
      }
      return Left(list);
    }
    
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<Map, Failure>> metrics(int userId) async {
    final result = await datasource!.metrics(userId);
    return result;
  }

  Future<Either<int?, Failure>> getUnreadMessagesCount() async {
    Failure failure = Failure();
    final response =
        await ApiRequest.get(unreadMessagesCountApi, withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      var count = response.data['data']['unreadMessagesCount'];
      return Left(count);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }
   Future<Either<dynamic, Failure>> getdailyPrize() async {
    Failure failure = Failure();
    final response =
        await ApiRequest.post(getDailyPrize,{} ,withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      var type = response.data['data']["gift_data"]["type"];
      if(type=="coins"){
         return Left(response.data['data']["gift_data"]["gift"]);
      }else{
    
         return Left(StoreProduct.fromJson(response.data['data']["gift_data"]["gift"]));
      }
     
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }
  Future<Either<dynamic, Failure>> getdailyCheck() async {
    Failure failure = Failure();
    final response =
        await ApiRequest.get(getDailyCheck,withAuth: true);

          
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
    
     return Left(response.data['data']);
     
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }
}
