import 'dart:convert';

import 'package:alma_chat/Model/about.dart';
import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Repository/base_repository.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/exceptions/exception_handler.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/Service/request.dart';
import 'package:alma_chat/data/local_data_sources/user_datasource.dart';
import 'package:alma_chat/data/remote_data_sources/user_datasource.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../../../Service/storage_controller.dart';
import '../Service/Config/urls.dart';

class AuthRepository extends BaseRepository {
  final UserDataSource? source;
  final LocalUserDataSource localSource;
  AuthRepository({this.source, required this.localSource});
  Future<Either<User, Failure>> login(phone, password) async {
    try {
      final user = await source!.login(phone, password);
 
      return Left(user);
    } catch (e, stacktrace) {
      return Right(ExceptionHandler.handle(e, stacktrace));
    }
  }

  Future<Either<User, Failure>> signup(
      firstName, lastName, password, countryId, phone, gender) async {
    try {
      final mac = await source!.getDeviceId();
      final result = await source!.postWithoutAuth(signupApi, {
        'first_name': firstName,
        'last_name': lastName,
        'password': password,
        'country_id': countryId,
        'phone': phone,
        'gender': gender,
        'device_id': mac
      });
      final user = User.fromJson(result['data']['user']['profile_with_rooms']);
      user.accessToken = result['data']['token'];
      StorageController().user =
          jsonEncode(result['data']['user']['profile_with_rooms']);
      StorageController().accessToken = result['data']['token'];
      return Left(user);
    } catch (e, stacktrace) {
      return Right(ExceptionHandler.handle(e, stacktrace));
    }
  }

  Future<Either<String, Failure>> logout() async {
    Failure failure = Failure();
    final response = await ApiRequest.post(
      logoutApi,
      '',
      withAuth: true,
    );
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    } else if (response.statusCode == 200) {
      String res = 'logout success';
      return Left(res);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<String?, Failure>> deleteAccount() async {
    Failure failure = Failure();
    final response = await ApiRequest.delete(userApi, null, withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error'.tr, type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode == 200) {
      return Left('Deleted account successfully'.tr);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error'.tr);
    return Right(failure);
  }

  Future<Either<String, Failure>> unlinkSocialAccount(
      {required String socialProvider}) async {
    Failure failure = Failure();

    final response = await ApiRequest.delete(
        '$unLinkSocialAccount/$socialProvider', null,
        withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error'.tr, type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode == 200) {
      return Left(socialProvider);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error'.tr);
    return Right(failure);
  }

  Future<Either<User?, Failure>> getInfoFromSocialToken(
      {required String socialToken,
      required String socialProvider,
      required bool auth}) async {
    try {
      final mac = await source!.getDeviceId();

      final formData = {
        'accessToken': socialToken,
        'driver': socialProvider,
        'device_id': mac,
      };
      var func = source!.postWithoutAuth;
      if (auth) func = source!.post;
      final response = await func(getSocialLogin, formData);

      if (!auth) {
        User user = User.fromJson(response['data']['user']);
        user.accessToken = response['data']['token'];
        return Left(user);
      } else {
        return Left(User());
      }
    } catch (e, stacktrace) {
      return Right(ExceptionHandler.handle(e, stacktrace));
    }
  }

  Future<Either<String?, Failure>> changePassword(
      String oldPassword, String newPassword) async {
    Failure failure = Failure();
    dio.FormData formData = dio.FormData.fromMap({
      'old': oldPassword,
      'new': newPassword,
    });
    final response =
        await ApiRequest.post(resetPasswordApi, formData, withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error'.tr, type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode == 200) {
      return Left('changed password successfully'.tr);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error'.tr);
    return Right(failure);
  }

  Future<Either<List<About?>, Failure>> getAbout() async {
    Failure failure = Failure();
    var response = await ApiRequest.get(getAboutApi, withAuth: false);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode == 200) {
      List<About?> allAbout = [];
      for (var item in response.data['data']) {
        About? about = About.fromJson(item);
        allAbout.add(about);
      }
      return Left(allAbout);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error'.tr);
    return Right(failure);
  }

  Future<Either<Map<dynamic, dynamic>, Failure>> refreshToken() async {
    try {
      final result = await source!.refreshToken();
      log('Token refresh: ${result['data']['token']}');
      localSource.setToken(result['data']['token']);
     
      return Left(result);
    } catch (e, stacktrace) {
      return Right(ExceptionHandler.handle(e, stacktrace));
    }
  }
}
