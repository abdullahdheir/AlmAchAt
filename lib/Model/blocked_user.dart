import 'package:alma_chat/Service/util.dart';

class BlockedUser {
  int? userId;
  int? blockedId;
  String? updatedAt;
  String? createdAt;
  int? id;

  BlockedUser(
      {this.userId, this.blockedId, this.updatedAt, this.createdAt, this.id});

  BlockedUser.fromJson(Map<String, dynamic> json) {
    userId = Utils.parse(json['user_id']);
    blockedId = Utils.parse(json['blocked_id']);
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = Utils.parse(json['id']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['user_id'] = userId;
    data['blocked_id'] = blockedId;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    return data;
  }
}
