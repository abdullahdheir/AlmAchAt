import 'package:alma_chat/Model/room.dart';

import 'user.dart';

class FullProfile {
  User? user;
  List<Room?> rooms = [];
  List<User?> friends = [];

  FullProfile(this.user, this.rooms, this.friends);

  FullProfile.fromJson(Map json) {
    user = User.fromJson(json['profile_with_rooms']);

    if (json['profile_with_rooms']['room'] != []) {
      for (var item in json['profile_with_rooms']['rooms']) {
        // log(item);
        rooms.add(Room.fromJson(item));
      }
    }
    if (json['fiends'] != []) {
      for (var item in json['friends']) {
        // log(item);
        friends.add(User.fromJson(item));
      }
    }
    // room = Room.fromJson(json['profile_with_rooms']['room']);
  }
}
