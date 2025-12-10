import 'package:alma_chat/data/remote_data_sources/base_datasource.dart';

class RoomGiftDataSource extends BaseDataSource {
  RoomGiftDataSource({required super.dio, super.headers});

  Future<String?> downloadGift(String giftPath, int id) async {
    final path = await download(giftPath);
    // log('downloaded gift $path');
    // Box box = Hive.box('room_gift');
    // await box.put(id.toString(), path);
    return path;
  }
}
