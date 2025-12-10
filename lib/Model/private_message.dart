import '../Service/util.dart';

class PrivateMessage {
  int? id;
  int? senderId;
  int? chatId;
  String? type;
  String? message;
  bool? readBySender;
  bool? readByReciever;
  String? createdAt;
  String? updatedAt;

  PrivateMessage(
      {this.id,
      this.senderId,
      this.chatId,
      this.type,
      this.message,
      this.readByReciever,
      this.readBySender,
      this.createdAt,
      this.updatedAt});

  PrivateMessage.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    senderId = Utils.parse(json['sender_id']);
    chatId = Utils.parse(json['chat_id']);
    type = json['type'];
    message = json['message'];
    readBySender = json['read_by_sender'] == 1 ? true : false;
    readByReciever = json['read_by_reciever'] == 1 ? true : false;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['sender_id'] = senderId;
    data['chat_id'] = chatId;
    data['type'] = type;
    data['message'] = message;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }

  @override
  String toString() {
    return 'PrivateMessage(id: $id, senderId: $senderId, chatId: $chatId, type: $type, message: $message, readBySender: $readBySender, readByReciever: $readByReciever, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}
