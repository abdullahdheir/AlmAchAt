// class Host {
//   int? id;
//   String? firstName;
//   String? lastName;
//   int? phone;
//   String? birth;
//   int? countryId;
//   String? gender;
//   int? uID;
//   String? profileImage;
//   String? coverImage;
//   String? nickname;
//   String? bio;
//   String? role;
//   int? coins;
//   int? diamonds;
//   int? normalLevelId;
//   int? wealthLevelId;
//   int? attractionLevelId;
//   int? featureVipId;
//   int? agencyId;
//   int? isDeleted;
//   String? createdAt;
//   String? updatedAt;
//   int? normalLevelPoints;
//   int? wealthLevelPoints;
//   int? attractionLevelPoints;
//   int? isChargeAgent;
//   int? chargingBalance;
//   bool? hasAgency;
//   int? followers;
//   int? friends;
//   int? followings;
//
//   Host(
//       {this.id,
//         this.firstName,
//         this.lastName,
//         this.phone,
//         this.birth,
//         this.countryId,
//         this.gender,
//         this.uID,
//         this.profileImage,
//         this.coverImage,
//         this.nickname,
//         this.bio,
//         this.role,
//         this.coins,
//         this.diamonds,
//         this.normalLevelId,
//         this.wealthLevelId,
//         this.attractionLevelId,
//         this.featureVipId,
//         this.agencyId,
//         this.isDeleted,
//         this.createdAt,
//         this.updatedAt,
//         this.normalLevelPoints,
//         this.wealthLevelPoints,
//         this.attractionLevelPoints,
//         this.isChargeAgent,
//         this.chargingBalance,
//         this.hasAgency,
//         this.followers,
//         this.friends,
//         this.followings});
//
//   Host.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     firstName = json['first_name'];
//     lastName = json['last_name'];
//     phone = json['phone'];
//     birth = json['birth'];
//     countryId = json['country_id'];
//     gender = json['gender'];
//     uID = json['UID'];
//     profileImage = json['profile_image'];
//     coverImage = json['cover_image'];
//     nickname = json['nickname'];
//     bio = json['bio'];
//     role = json['role'];
//     coins = json['coins'];
//     diamonds = json['diamonds'];
//     normalLevelId = json['normal_level_id'];
//     wealthLevelId = json['wealth_level_id'];
//     attractionLevelId = json['attraction_level_id'];
//     featureVipId = json['feature_vip_id'];
//     agencyId = json['agency_id'];
//     isDeleted = json['is_deleted'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     normalLevelPoints = json['normal_level_points'];
//     wealthLevelPoints = json['wealth_level_points'];
//     attractionLevelPoints = json['attraction_level_points'];
//     isChargeAgent = json['is_charge_agent'];
//     chargingBalance = json['charging_balance'];
//     hasAgency = json['hasAgency'];
//     followers = json['followers'];
//     friends = json['friends'];
//     followings = json['followings'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = {};
//     data['id'] = id;
//     data['first_name'] = firstName;
//     data['last_name'] = lastName;
//     data['phone'] = phone;
//     data['birth'] = birth;
//     data['country_id'] = countryId;
//     data['gender'] =gender;
//     data['UID'] =uID;
//     data['profile_image'] = profileImage;
//     data['cover_image'] = coverImage;
//     data['nickname'] = nickname;
//     data['bio'] = bio;
//     data['role'] = role;
//     data['coins'] = coins;
//     data['diamonds'] = diamonds;
//     data['normal_level_id'] = normalLevelId;
//     data['wealth_level_id'] = wealthLevelId;
//     data['attraction_level_id'] = attractionLevelId;
//     data['feature_vip_id'] = featureVipId;
//     data['agency_id'] = agencyId;
//     data['is_deleted'] = isDeleted;
//     data['created_at'] = createdAt;
//     data['updated_at'] = updatedAt;
//     data['normal_level_points'] = normalLevelPoints;
//     data['wealth_level_points'] = wealthLevelPoints;
//     data['attraction_level_points'] = attractionLevelPoints;
//     data['is_charge_agent'] = isChargeAgent;
//     data['charging_balance'] = chargingBalance;
//     data['hasAgency'] = hasAgency;
//     data['followers'] = followers;
//     data['friends'] = friends;
//     data['followings'] = followings;
//     return data;
//   }
// }

import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Service/util.dart';

class Host {
  double? hours;
  int? days;
  String? createdAt;
  User? user;

  Host({this.hours, this.days, this.createdAt, this.user});

  Host.fromJson(Map<String, dynamic> json) {
    hours =
        json['hours'] != null ? double.parse(json['hours'].toString()) : 0.00;
    days = Utils.parse(json['days']);
    createdAt = json['created_at'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['hours'] = hours;
    data['days'] = days;
    data['created_at'] = createdAt;
    if (user != null) {
      data['user'] = user?.toJson();
    }
    return data;
  }
}
