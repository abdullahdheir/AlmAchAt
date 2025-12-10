import 'package:alma_chat/Service/Config/urls.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:dio/dio.dart';

import 'base_datasource.dart';

class ChatDataSource extends BaseDataSource {
  @override
  Map<String, String>? headers;
  @override
  Dio dio;
  ChatDataSource({required this.dio, this.headers}) : super(dio: dio);
  Future<Map> markAllAsRead(int chatId) async {
    log('marking messages as read');
    final data = await get('$markAllAsReadUrl/$chatId');
    return data;
  }

  Future<bool> deleteChat(int chatId) async {
    final result = await delete('$getPrivateChatApi/$chatId');
    return result;
  }

  Future<Map> getChatMessages({required int chatId, int? page = 1}) async {
    final result = await get('$getPrivateChatApi/$chatId?page=$page');
    return result;
  }
}
