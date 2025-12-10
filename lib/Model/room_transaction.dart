import 'package:alma_chat/Model/room.dart';
import 'package:alma_chat/Model/user.dart';

class RoomTransaction {
  double? diamonds;
  double? totalDiamonds;
  User? donor;
  Room? room;

  RoomTransaction();
  RoomTransaction.fromJson(Map data)
      : diamonds = data['diamonds'] != null
            ? double.parse(data['diamonds'].toString())
            : 0.00,
        totalDiamonds = data['totalDiamonds'] != null
            ? double.parse(data['totalDiamonds'].toString())
            : 0.00,
        donor = data['donor'] != null ? User.fromJson(data['donor']) : null,
        room = data['room'] != null ? Room.fromJson(data['room']) : null;
}
