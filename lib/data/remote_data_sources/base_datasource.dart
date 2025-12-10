import 'dart:convert';

import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/Service/exceptions/exceptions.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

import '../../app_version.dart';

class BaseDataSource {
  Map<String, String>? headers;
  final Dio dio;
  BaseDataSource({required this.dio, this.headers});
  Future<Map> get(String url) async {
    print(url);
    print(headers);
    try {
      final response = await dio.get(url, options: Options(headers: headers));

      final data = response.data;
      log('response $data');
      if (response.statusCode != 200) {
        if (response.statusCode == 401) {
          Get.offAllNamed(AppRoute.Auth);
        }
        throw ResponseException(message: data['message']);
      }
      return data;
    } on DioError catch (e) {
      if (e.response == null) {
        throw NetworkException();
      }

      if (e.response?.statusCode == 401) {
        if (!Get.currentRoute.contains(AppRoute.Auth)) {
          Get.offAllNamed(AppRoute.Auth);
        }
      }
log('dio error, ${e.response?.data}');
      log('dio error, ${e.response?.statusCode}');
      throw ResponseException(
          message: e.response?.data['message'] ?? 'server error');
    } catch (e) {
      throw NetworkException();
    }
  }

  Future<Map> post(String url, body) async {
    try {
      log('request body $body');
      final response = await dio.post(url,
          data: body,
          options: Options(
            headers: headers,
          ));
      final data = response.data;
      log(data);
      if (response.statusCode != 200) {
        throw ResponseException(message: data['message']);
      }
      return data;
    } on DioError catch (e) {
      if (e.response == null) {
        throw NetworkException();
      }
      log('dio error ${e.response?.data}');
      throw ResponseException(
          message: e.response?.data['message'] ?? 'server error');
    } catch (e) {
      log('register exception $e');
      throw NetworkException();
    }
  }

  Future<Map> postWithoutAuth(String url, body) async {
    try {
      final response = await dio.post(url,
          data: body,
          options: Options(headers: {
            'Accpet': 'application/json',
            'x-localization': Get.locale == const Locale('ar') ? 'ar' : 'en',
            'x-version': AppVersion.appVersion
          }));

      final data = response.data;
      if (response.statusCode != 200) {
        throw ResponseException(message: data['message']);
      }
      return data;
    } on DioError catch (e) {
      log(e.message);
      log(e.response?.statusCode);
      if (e.response == null) {
        throw NetworkException();
      }
      log('dio error');
       log( e.response?.data);
      throw ResponseException(
          message: e.response?.data['message'] ?? 'server error');
    } catch (e) {
      log(e);
      throw NetworkException();
    }
  }

  Future<bool> delete(String url) async {
    try {
      final response =
          await dio.delete(url, options: Options(headers: headers));
      if (response.statusCode != 200) {
        throw ResponseException(message: response.data['message']);
      }
      return true;
    } catch (e) {
      log(e);
      throw NetworkException();
    }
  }

  Future<String?> download(String url,
      {Function(int recieved, int total)? onProgress}) async {
    final urlParts = url.split('/');
    String fileName = urlParts[urlParts.length - 1];
    final path = await getApplicationDocumentsDirectory();
    final filePath = '${path.path}/$fileName';
    log('image path $filePath');
    final response = await dio
        .download(url, filePath,
            options: Options(headers: headers), onReceiveProgress: onProgress)
        .onError((error, stackTrace) => log(error));
    log('download gif response ${response.statusCode}');
    log(response.data.toString());
    if (response.statusCode == 200) {
      return filePath;
    } else {
      log('download image response error');
      throw ResponseException(message: response.data['message']);
    }
  }
}
