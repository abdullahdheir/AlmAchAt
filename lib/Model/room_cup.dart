import 'package:alma_chat/Service/util.dart';

class RoomCup {
  int? id;
  int? ownerId;
  int? uID;
  int? countryId;
  String? name;
  String? image;
  String? status;
  int? typeId;
  int? mics;
  String? pinnedMessage;
  String? welcomeMessage;
  int? live;
  int? trend;
  int? coins;
  String? password;
  String? bgImage;
  String? createdAt;
  String? updatedAt;
  int? totalDiamonds;

  RoomCup(
      {this.id,
      this.ownerId,
      this.uID,
      this.countryId,
      this.name,
      this.image,
      this.status,
      this.typeId,
      this.mics,
      this.pinnedMessage,
      this.welcomeMessage,
      this.live,
      this.trend,
      this.coins,
      this.password,
      this.bgImage,
      this.createdAt,
      this.updatedAt,
      this.totalDiamonds});

  RoomCup.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    ownerId = Utils.parse(json['owner_id']);
    uID = Utils.parse(json['UID']);
    countryId = Utils.parse(json['country_id']);
    name = json['name'];
    image = Utils.addStorageUrl(link: json['image']);
    status = json['status'];
    typeId = Utils.parse(json['type_id']);
    mics = json['mics'];
    pinnedMessage = json['pinned_message'];
    welcomeMessage = json['welcome_message'];
    live = json['live'];
    trend = json['trend'];
    coins = Utils.parse(json['coins']);
    password = json['password'];
    bgImage = Utils.addStorageUrl(link: json['bg_image']);
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    totalDiamonds = Utils.parse(json['total_diamonds']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['owner_id'] = ownerId;
    data['UID'] = uID;
    data['country_id'] = countryId;
    data['name'] = name;
    data['image'] = image;
    data['status'] = status;
    data['type_id'] = typeId;
    data['mics'] = mics;
    data['pinned_message'] = pinnedMessage;
    data['welcome_message'] = welcomeMessage;
    data['live'] = live;
    data['trend'] = trend;
    data['coins'] = coins;
    data['password'] = password;
    data['bg_image'] = bgImage;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['total_diamonds'] = totalDiamonds;
    return data;
  }
}
