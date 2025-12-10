import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/data/remote_data_sources/telegram_datasource.dart';
import '../Model/user.dart';
import '../Service/util.dart';

class TelegramRepository {
  TelegramDataSource source;
  TelegramRepository({required this.source});
  Future<bool> sendMessage(
      {required User user, required String message}) async {
    try {
      String msg = '*user*: ${Utils.fullName(user: user)}';
      msg += '\n*time*: ${DateTime.now()}';
      msg += '\n*message*: $message';
      return await source.sendMessage(msg);
    } catch (e) {
      log('telegram send message exception');
      log(e);
      return false;
    }
  }
}
