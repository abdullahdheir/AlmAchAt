import 'dart:convert';

import 'package:alma_chat/Model/user.dart';

import '../Service/Config/urls.dart';
import '../Service/util.dart';

class Room {
  int? id;
  int? ownerId;
  int? uID;
  int? countryId;
  String? name;
  String? image;
  String? status;
  int? type;
  int? mics;
  String? pinnedMessage;
  String? welcomeMessage;
  int? live;
  int? trend;
  double? coins;
  String? password;

  String? bgImage;

  // Null? bgSound;
  String? createdAt;
  String? updatedAt;
  User? owner;
  List<User>? members;
  int? activeCount;
  String? cover;

  Room({
    this.id,
    this.ownerId,
    this.uID,
    this.countryId,
    this.name,
    this.image,
    this.status,
    this.type,
    this.mics,
    this.pinnedMessage,
    this.welcomeMessage,
    this.live,
    this.trend,
    this.coins,
    this.password,
    this.bgImage,
    // this.bgSound,
    this.createdAt,
    this.updatedAt,
    this.owner,
    this.members,
    this.activeCount,
    this.cover,
  });

  Room.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    ownerId = Utils.parse(json['owner_id']);
    uID = Utils.parse(json['UID']);
    countryId = Utils.parse(json['country_id']);
    name = json['name'];
    status = json['status'];
    type = Utils.parse(json['type_id']);
    mics = Utils.parse(json['mics']);
    pinnedMessage = json['pinned_message'];
    welcomeMessage = json['welcome_message'];
    live = Utils.parse(json['live']);
    trend = Utils.parse(json['trend']);
    coins = json['transactions_sum_diamonds'] != null
        ? double.parse(json['transactions_sum_diamonds'].toString())
        : 0;
    password = json['password'];
    if (json['image'] != null) {
      if (json['image']
          .toString()
          .contains(RegExp(r'http', caseSensitive: false))) {
        image = json['image'];
      } else {
        image = STORAGE_URL + json['image'].toString();
      }
    } else {
      image = json['image'];
    }

    if (json['cover'] != null) {
      if (json['cover']
          .toString()
          .contains(RegExp(r'http', caseSensitive: false))) {
        cover = json['cover'];
      } else {
        cover = STORAGE_URL + json['cover'].toString();
      }
    } else {
      cover = json['cover'];
    }

    // cover = Utils.addStorageUrl(link: json['cover']);

    // bgSound = json['bg_sound'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    owner = json['owner'] != null ? User.fromJson(json['owner']) : null;

    if (json['members'] != null) {
      members = <User>[];
      json['members'].forEach((v) {
        members!.add(User.fromJson(v));
      });
    }
    activeCount = Utils.parse(json['active_count']);

    // cover = Utils.addStorageUrl(link: json['cover']);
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
    data['type_id'] = type;
    data['mics'] = mics;
    data['pinned_message'] = pinnedMessage;
    data['welcome_message'] = welcomeMessage;
    data['live'] = live;
    data['trend'] = trend;
    data['coins'] = coins;
    data['password'] = password;
    data['bg_image'] = bgImage;
    // data['bg_sound'] = this.bgSound;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['active_count'] = activeCount;
    data['cover'] = cover;
    if (owner != null) {
      data['owner'] = owner!.toJson();
    }
    if (members != null) {
      data['members'] = members!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  String get roomsToString => jsonEncode(toJson());

  @override
  String toString() {
    return 'Room(id: $id, ownerId: $ownerId, uID: $uID, countryId: $countryId, name: $name,cover: $cover, image: $image, status: $status, type: $type, mics: $mics, pinnedMessage: $pinnedMessage, welcomeMessage: $welcomeMessage, live: $live, trend: $trend, coins: $coins, password: $password, bgImage: $bgImage, createdAt: $createdAt, updatedAt: $updatedAt, owner: $owner, members: $members, activeCount: $activeCount)';
  }

  Room copyWith({
    int? id,
    int? ownerId,
    int? uID,
    int? countryId,
    String? name,
    String? image,
    String? status,
    int? type,
    int? mics,
    String? pinnedMessage,
    String? welcomeMessage,
    int? live,
    int? trend,
    double? coins,
    String? password,
    String? bgImage,
    String? createdAt,
    String? updatedAt,
    User? owner,
    List<User>? members,
    int? activeCount,
    String? cover,
  }) {
    return Room(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      uID: uID ?? this.uID,
      countryId: countryId ?? this.countryId,
      name: name ?? this.name,
      image: image ?? this.image,
      status: status ?? this.status,
      type: type ?? this.type,
      mics: mics ?? this.mics,
      pinnedMessage: pinnedMessage ?? this.pinnedMessage,
      welcomeMessage: welcomeMessage ?? this.welcomeMessage,
      live: live ?? this.live,
      trend: trend ?? this.trend,
      coins: coins ?? this.coins,
      password: password ?? this.password,
      bgImage: bgImage ?? this.bgImage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      owner: owner ?? this.owner,
      members: members ?? this.members,
      activeCount: activeCount ?? this.activeCount,
      cover: cover ?? this.cover,
    );
  }
}

class Mic {
  int? index;
  String? userUid;
  bool? isLockedFromOwner = false;
  bool? muted;
  bool? speaking = false;

  Mic(
      {this.index,
      this.userUid,
      this.isLockedFromOwner,
      this.speaking,
      this.muted});

  Mic.fromJson(Map<String, dynamic> json) {
    index = Utils.parse(json['mic_index']);
    // isLockedFromOwner = json['is_locked'];
    // muted = json['isMuted'];
    isLockedFromOwner = false;
    muted = false;
    if (json['user'] != null) {
      userUid = json['user']['UID'].toString();
    }
  }

  deepCopy(Mic? newMic) {
    index = newMic?.index;
    isLockedFromOwner = newMic?.isLockedFromOwner;
    userUid = newMic?.userUid;
    muted = newMic?.muted;
  }

  @override
  String toString() {
    return 'Mic(index: $index, userUid: $userUid, isLockedFromOwner: $isLockedFromOwner, muted: $muted, speaking: $speaking)';
  }
}
