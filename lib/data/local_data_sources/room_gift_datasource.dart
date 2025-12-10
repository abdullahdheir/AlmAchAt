import 'package:alma_chat/Service/Debug/print.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LocalRoomGiftDataSource {
  LocalRoomGiftDataSource();

  Future<String?> getGift(int id) async {
    try {
      final box = Hive.box('room_gift');
      log('box opened');
      if (box.isNotEmpty && box.values.isNotEmpty) {
        log('box is not empty');
        final gift = box.get(id.toString());
        log('gift path $gift');
        if (gift != null) {
          return gift;
        }
      }
      return null;
    } catch (e) {
      return null;
      // nothing
    }
  }
}
