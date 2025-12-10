import 'package:alma_chat/Model/private_message.dart';
import 'package:alma_chat/Model/user.dart';

import '../Service/util.dart';

class OuterPrivateChat {
  int? id;
  int? senderId;
  int? receiverId;
  int? deletedBySender;
  int? deletedByReceiver;
  String? createdAt;
  String? updatedAt;
  User? sender;
  User? receiver;
  int? unreadCount;
  PrivateMessage? lMessage;

  OuterPrivateChat(
      {this.id,
      this.senderId,
      this.receiverId,
      this.deletedBySender,
      this.deletedByReceiver,
      this.createdAt,
      this.updatedAt,
      this.sender,
      this.receiver,
      this.unreadCount,
      this.lMessage});

  OuterPrivateChat.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    senderId = Utils.parse(json['sender_id']);
    receiverId = Utils.parse(json['reciever_id']);
    deletedBySender = json['deleted_by_sender'];
    deletedByReceiver = json['deleted_by_reciever'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    unreadCount = Utils.parse(json['unread_count']) ?? 0;
    sender = json['sender'] != null ? User.fromJson(json['sender']) : null;
    receiver =
        json['reciever'] != null ? User.fromJson(json['reciever']) : null;

    lMessage = json['last_message'] != null
        ? PrivateMessage.fromJson(json['last_message'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['sender_id'] = senderId;
    data['reciever_id'] = receiverId;
    data['deleted_by_sender'] = deletedBySender;
    data['deleted_by_reciever'] = deletedByReceiver;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['unread_count'] = unreadCount;
    if (sender != null) {
      data['sender'] = sender!.toJson();
    }
    if (receiver != null) {
      data['reciever'] = receiver!.toJson();
    }
    if (lMessage != null) {
      data['last_message'] = lMessage!.toJson();
    }
    return data;
  }

  @override
  String toString() {
    return 'OuterPrivateChat(id: $id, senderId: $senderId, receiverId: $receiverId, deletedBySender: $deletedBySender, deletedByReceiver: $deletedByReceiver, createdAt: $createdAt, updatedAt: $updatedAt, sender: $sender, receiver: $receiver, unreadCount: $unreadCount, lMessage: $lMessage)';
  }
}
