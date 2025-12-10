import 'package:alma_chat/Service/Config/headers.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiRequest {
  /// send get request
  static Future<Response?> get(url, {bool? withAuth}) async {
    try {
      Dio dio = Dio();
      var headers = AppHeaders.headers();
       
      if (withAuth != null) {
        headers = withAuth ? AppHeaders.authHeaders() : AppHeaders.headers();

      }
      print(headers);
      Response response =
          await dio.get(url ,options: Options(headers: headers));
          
          print(response);
      return response;
    } on DioError catch (e) {
       print(e.message);
      return e.response;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return null;
  }

  /// send post request
  static Future<Response?> post(url, data,
      {bool? withAuth, Function(int count, int total)? onSendProgress}) async {
    try {
      Dio dio = Dio();
      var headers = AppHeaders.headers();
      if (withAuth != null) {
        headers = withAuth ? AppHeaders.authHeaders() : AppHeaders.headers();
      }
      Response response = await dio.post(url,
          data: data,
          options: Options(
            headers: headers,
          ),
          onSendProgress: onSendProgress);
          
      return response;

    } on DioError catch (e) {
      print(e);
      return e.response;
    } catch (e) {
      
      if (kDebugMode) {
        print(e);
      }
    }
    return null;
  }

  /// send put request
  static Future<Response?> put(url, data, {bool? withAuth}) async {
    try {
      Dio dio = Dio();
      var headers = AppHeaders.headers();
      if (withAuth != null) {
        headers = withAuth ? AppHeaders.authHeaders() : AppHeaders.headers();
      }
      Response response =
          await dio.put(url, data: data, options: Options(headers: headers));
      return response;
    } on DioError catch (e) {
      return e.response;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return null;
  }

  /// send delete request
  static Future<Response?> delete(url, data, {bool? withAuth}) async {
    try {
      Dio dio = Dio();
      var headers = AppHeaders.headers();
      if (withAuth != null) {
        headers = withAuth ? AppHeaders.authHeaders() : AppHeaders.headers();
      }
      Response response =
          await dio.delete(url, data: data, options: Options(headers: headers));

      return response;
    } on DioError catch (e) {
      return e.response;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return null;
  }
}
