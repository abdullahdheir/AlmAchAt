import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Service/Config/urls.dart';
import 'package:alma_chat/Service/util.dart';

class PublicGift {
  User? sender;
  String? reciever;
  String? gifIcon;
  int? count;
  int? roomUid;
  PublicGift(
      {this.sender, this.reciever, this.gifIcon, this.count, this.roomUid});
  PublicGift.fromJson(Map data) {
    sender = data['sender'] != null ? User.fromJson(data['sender']) : null;
    reciever = data['reciever'];
    gifIcon =
        data['gift_icon'] != null ? '$STORAGE_URL${data['gift_icon']}' : null;
    count = data['count'];
    roomUid = Utils.parse(data['room_uid']);
  }
}
