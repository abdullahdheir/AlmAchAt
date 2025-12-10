import 'package:alma_chat/Model/room.dart';
import 'package:alma_chat/Model/user.dart';

class SearchUser {
  List<User?>? users;
  List<Room?>? rooms;
  SearchUser({this.users, this.rooms});

  SearchUser.fromJson(Map<String, dynamic> json) {
    if (json['users'] != null) {
      users = <User>[];
      json['users'].forEach((v) {
        users?.add(User.fromJson(v));
      });
    }
    if (json['rooms'] != null) {
      rooms = <Room>[];
      json['rooms'].forEach((v) {
        rooms?.add(Room.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (users != null) {
      data['users'] = users?.map((v) => v?.toJson()).toList();
    }
    if (rooms != null) {
      data['rooms'] = rooms?.map((v) => v?.toJson()).toList();
    }
    return data;
  }
}
