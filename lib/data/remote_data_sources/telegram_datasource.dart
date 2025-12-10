import 'package:alma_chat/Service/exceptions/exceptions.dart';
import 'package:dio/dio.dart';
import '../../Service/Config/telegram_urls.dart';

class TelegramDataSource {
  Dio dio;
  TelegramDataSource({required this.dio});

  Future<bool> sendMessage(String message) async {
    try {
      final response = await dio.post(SEND_MESSAGE, data: {
        'chat_id': CHAT_ID,
        'text': message,
        'parse_mode': 'Markdown'
      });
      if (response.statusCode == 200) return true;
      return false;
    } catch (e) {
      throw NetworkException();
    }
  }
}
