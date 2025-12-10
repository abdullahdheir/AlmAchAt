import 'package:alma_chat/Service/request.dart';
import 'package:dio/dio.dart';

class BaseRepository {
  Future<Response?> create(url, data) async {
    final response = await ApiRequest.post(url, data, withAuth: true);
    return response;
  }

  Future<Response?> all(url) async {
    final response = await ApiRequest.get(url, withAuth: true);
    return response;
  }
}
