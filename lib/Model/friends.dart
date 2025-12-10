import 'package:alma_chat/Model/user.dart';

import '../Service/util.dart';

enum FriendType {
  follower,
  follow,
  visitor,
}

class Friends {
  late FriendType friendType;
  int? id;
  int? followerId;
  int? followeeId;
  String? createdAt;
  String? updatedAt;
  User? user;

  Friends(
      {required this.friendType,
      this.id,
      this.followerId,
      this.followeeId,
      this.createdAt,
      this.updatedAt,
      this.user});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, User>{};

    if (friendType == FriendType.visitor) {
      data['id'] = id;
      data['user_id'] = followeeId;
      data['visitor_id'] = followerId;
      data['created_at'] = createdAt;
      data['updated_at'] = updatedAt;
      if (user != null) {
        data['visitor'] = user!.toJson();
      }
    } else {
      data['id'] = id;
      data['follower_id'] = followerId;
      data['followee_id'] = followeeId;
      data['created_at'] = createdAt;
      data['updated_at'] = updatedAt;
      if (user != null) {
        if (friendType == FriendType.follower) {
          data['follower'] = user!.toJson();
        } else if (friendType == FriendType.follow) {
          data['followee'] = user!.toJson();
        }
      }
    }

    return data;
  }

  void fromJson(Map<String, dynamic> json) {
    if (friendType == FriendType.visitor) {
      id = Utils.parse(json['id']);
      followeeId = Utils.parse(json['user_id']);
      followerId = Utils.parse(json['visitor_id']);
      createdAt = json['created_at'];
      updatedAt = json['updated_at'];
      user =
      json['visitor'] != null ? User.fromJson(json['visitor']) : null;
    } else {
      id = json['id'];
      followerId = Utils.parse(json['follower_id']);
      followeeId = Utils.parse(json['followee_id']);
      createdAt = json['created_at'];
      updatedAt = json['updated_at'];

      if (friendType == FriendType.follower) {
        user =
            json['follower'] != null ? User.fromJson(json['follower']) : null;
      } else if (friendType == FriendType.follow) {
        user =
            json['followee'] != null ? User.fromJson(json['followee']) : null;
      }
    }
  }

// FollowersFollows.fromJson(Map<String, dynamic> json) {
//   id = json['id'];
//   followerId = json['follower_id'];
//   followeeId = json['followee_id'];
//   createdAt = json['created_at'];
//   updatedAt = json['updated_at'];
//
//   if (follower){
//     user = json['follower'] != null ? User.fromJson(json['follower']) : null;
//   }
//   else{
//     user = json['followee'] != null ? User.fromJson(json['followee']) : null;
//   }
// }
}
