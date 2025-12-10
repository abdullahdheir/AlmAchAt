import 'dart:convert';

import 'package:alma_chat/Service/Config/urls.dart';
import 'package:alma_chat/Service/exceptions/exception_handler.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/Service/storage_controller.dart';
import 'package:alma_chat/data/remote_data_sources/base_datasource.dart';
import 'package:dartz/dartz.dart';
import 'package:unique_identifier/unique_identifier.dart';

import '../../Model/user.dart';
import '../../Service/Debug/print.dart';

class UserDataSource extends BaseDataSource {
  final StorageController storageController;
  UserDataSource({required super.dio, required this.storageController});
  Future<Either<Map, Failure>> metrics(int userId) async {
    try {
      final data = await get('$getUserMetricsUrl/$userId');
      return Left(data['data']);
    } catch (e, stacktrace) {
      return Right(ExceptionHandler.handle(e, stacktrace));
    }
  }

  Future<Map<dynamic, dynamic>> refreshToken() async {
    final data = await get(refreshApi);
    return data;
  }

  Future<User> login(String phone, String password) async {
    final mac = await getDeviceId();

    final result = await postWithoutAuth(
        loginApi, {'phone': phone, 'password': password, 'device_id': mac})
        ;   
    final user = User.fromJson(result['data']['user']['profile_with_rooms']);
  
    user.accessToken = result['data']['token'];
    storageController.user =
        jsonEncode(result['data']['user']['profile_with_rooms']);
    storageController.accessToken = result['data']['token'];



    return user;
  }

  Future<String> getDeviceId() async {
    try {
      final deviceId = await UniqueIdentifier.serial;
      log('device id is $deviceId');
      return deviceId ?? '';
    } catch (e) {
      log('failed to get device id');
      log(e);
      return '';
    }
  }
}
