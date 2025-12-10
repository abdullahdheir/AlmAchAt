import 'package:alma_chat/Model/user.dart';

import '../Service/util.dart';

class MessageText {
  int? id;
  String? text;
  String? file;
  MessageType? type;
  User? sender;
  List? settings;
  List<String>? mentions;
  String? createdAt;
  String? updatedAt;
  bool? systemMessage;
  Function? onTap;
  dynamic payload;

  MessageText(
      {this.createdAt,
      this.id,
      this.text,
      this.settings,
      this.sender,
      this.updatedAt,
      this.mentions,
      this.systemMessage,
      this.payload,
      this.onTap});

  MessageText.fromJson(Map data) {
    id = Utils.parse(data['id']);
    text = data['message'];
    file = data['file'];
    sender = data['user'] != null ? User.fromJson(data['user']) : null;
    type = getType(data['type']);
    settings = data['user_settings'];
    createdAt = data['created_at'];
    mentions = data['mentions'];
    payload = data['data'];
    updatedAt = data['updated_at'];
  }
  getType(String? type) {
    if (type == 'img') return MessageType.file;
    if (type == 'text') return MessageType.text;
    if (type == 'dice') return MessageType.dice;
    if (type == 'roshambo') return MessageType.roshambo;
    if (type == 'lucknum') return MessageType.lucknum;
    return null;
  }
}

enum MessageType { file, text, dice, roshambo, lucknum }
