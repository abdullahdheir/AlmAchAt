import 'package:alma_chat/Model/vip.dart';

import '../Service/util.dart';

class UserCup {
  int? id;
  String? firstName;
  String? lastName;
  int? phone;
  String? birth;
  int? countryId;
  String? gender;
  int? uID;
  String? profileImage;
  String? coverImage;
  String? nickname;
  String? bio;
  int? coins;
  int? diamonds;
  int? normalLevelId;
  int? wealthLevelId;
  int? attractionLevelId;
  int? vipId;
  int? agencyId;
  int? isDeleted;
  String? createdAt;
  String? updatedAt;
  int? normalLevelPoints;
  int? wealthLevelPoints;
  int? attractionLevelPoints;
  int? isChargeAgent;
  int? chargingBalance;
  int? totalDiamonds;
  bool? hasAgency;
  int? followers;
  int? friends;
  int? followings;
  int? visitors;
  Vip? vip;


  UserCup({
    this.id,
    this.firstName,
    this.lastName,
    this.phone,
    this.birth,
    this.countryId,
    this.gender,
    this.uID,
    this.profileImage,
    this.coverImage,
    this.nickname,
    this.bio,
    this.coins,
    this.diamonds,
    this.normalLevelId,
    this.wealthLevelId,
    this.attractionLevelId,
    this.agencyId,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.normalLevelPoints,
    this.wealthLevelPoints,
    this.attractionLevelPoints,
    this.isChargeAgent,
    this.chargingBalance,
    this.totalDiamonds,
    this.hasAgency,
    this.followers,
    this.friends,
    this.followings,
    this.visitors,
  });

  UserCup.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    firstName = json['first_name'];
    lastName = json['last_name'];
    phone = Utils.parse(json['phone']);
    birth = json['birth'];
    countryId = json['country_id'];
    gender = json['gender'];
    uID = json['UID'];
    profileImage = Utils.addStorageUrl(link: json['profile_image']);
    coverImage = Utils.addStorageUrl(link: json['cover_image']);
    nickname = json['nickname'];
    bio = json['bio'];
    coins = Utils.parse(json['coins']);
    diamonds = Utils.parse(json['diamonds']);
    normalLevelId = Utils.parse(json['normal_level_id']);
    wealthLevelId = Utils.parse(json['wealth_level_id']);
    attractionLevelId = Utils.parse(json['attraction_level_id']);
    agencyId = json['agency_id'];
    isDeleted = json['is_deleted'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    normalLevelPoints = Utils.parse(json['normal_level_points']);
    wealthLevelPoints = json['wealth_level_points'];
    attractionLevelPoints = json['attraction_level_points'];
    isChargeAgent = json['is_charge_agent'];
    chargingBalance = json['charging_balance'];
    totalDiamonds = Utils.parse(json['total_diamonds']);
    hasAgency = json['hasAgency'];
    followers = Utils.parse(json['followers']);
    friends = Utils.parse(json['friends']);
    followings = Utils.parse(json['followings']);
    visitors = Utils.parse(json['visitors']);
    vip = json['vip'] != null ? Vip.fromJson(json['vip']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['phone'] = phone;
    data['birth'] = birth;
    data['country_id'] = countryId;
    data['gender'] = gender;
    data['UID'] = uID;
    data['profile_image'] = profileImage;
    data['cover_image'] = coverImage;
    data['nickname'] = nickname;
    data['bio'] = bio;
    data['coins'] = coins;
    data['diamonds'] = diamonds;
    data['normal_level_id'] = normalLevelId;
    data['wealth_level_id'] = wealthLevelId;
    data['attraction_level_id'] = attractionLevelId;
    data['agency_id'] = agencyId;
    data['is_deleted'] = isDeleted;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['normal_level_points'] = normalLevelPoints;
    data['wealth_level_points'] = wealthLevelPoints;
    data['attraction_level_points'] = attractionLevelPoints;
    data['is_charge_agent'] = isChargeAgent;
    data['charging_balance'] = chargingBalance;
    data['total_diamonds'] = totalDiamonds;
    data['hasAgency'] = hasAgency;
    data['followers'] = followers;
    data['friends'] = friends;
    data['followings'] = followings;
    data['visitors'] = visitors;
    return data;
  }
}
