import 'package:alma_chat/Model/user.dart';

import '../Service/util.dart';
import 'host.dart';

class Agency {
  int? id;
  String? nameAr;
  String? nameEn;
  String? profile;
  String? background;
  String? descriptionAr;
  String? descriptionEn;
  int? ownerId;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  int? uid;
  User? owner;
  int? hostsCount;
  int? newHostsCount;
  List<Host>? hosts;

  Agency(
      {this.id,
      this.nameAr,
      this.nameEn,
      this.profile,
      this.background,
      this.descriptionAr,
      this.descriptionEn,
      this.ownerId,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.uid,
      this.owner,
      this.hosts,
      this.hostsCount,
      this.newHostsCount});

  Agency.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    nameAr = json['name_ar'];
    nameEn = json['name_en'];
    // profile = json['profile'];
    // background = json['background'];
    profile = Utils.addStorageUrl(link: json['profile']);
    background = Utils.addStorageUrl(link: json['background']);
    descriptionAr = json['description_ar'];
    descriptionEn = json['description_en'];
    ownerId = Utils.parse(json['owner_id']);
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    uid = Utils.parse(json['uid']);
    hostsCount = json['hosts_count'];
    newHostsCount = json['new_hosts_count'];
    owner = json['owner'] != null ? User.fromJson(json['owner']) : null;
    if (json['hosts'] != null) {
      hosts = <Host>[];
      json['hosts'].forEach((v) {
        hosts?.add(Host.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name_ar'] = nameAr;
    data['name_en'] = nameEn;
    data['profile'] = profile;
    data['background'] = background;
    data['description_ar'] = descriptionAr;
    data['description_en'] = descriptionEn;
    data['owner_id'] = ownerId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    data['uid'] = uid;
    data['hosts_count'] = hostsCount;
    data['new_hosts_count'] = newHostsCount;
    if (owner != null) {
      data['owner'] = owner!.toJson();
    }
    if (hosts != null) {
      data['hosts'] = hosts?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

// class Owner {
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
//
//   // int? isDeleted;
//   // String? googleId;
//   // String? facebookId;
//   String? createdAt;
//   String? updatedAt;
//
//   // int? points;
//   int? isChargeAgent;
//   int? chargingBalance;
//
//   Owner(
//       {this.id,
//       this.firstName,
//       this.lastName,
//       this.phone,
//       this.birth,
//       this.countryId,
//       this.gender,
//       this.uID,
//       this.profileImage,
//       this.coverImage,
//       this.nickname,
//       this.bio,
//       this.role,
//       this.coins,
//       this.diamonds,
//       this.normalLevelId,
//       this.wealthLevelId,
//       this.attractionLevelId,
//       // this.isDeleted,
//       // this.googleId,
//       // this.facebookId,
//       this.createdAt,
//       this.updatedAt,
//       // this.points,
//       this.isChargeAgent,
//       this.chargingBalance});
//
//   Owner.fromJson(Map<String, dynamic> json) {
//     id = Utils.parse(json['id']);
//     firstName = json['first_name'];
//     lastName = json['last_name'];
//     phone = Utils.parse(json['phone']);
//     birth = json['birth'];
//     countryId = Utils.parse(json['country_id']);
//     gender = json['gender'];
//     uID = Utils.parse(json['UID']);
//     profileImage = json['profile_image'];
//     coverImage = json['cover_image'];
//     nickname = json['nickname'];
//     bio = json['bio'];
//     role = json['role'];
//     coins = Utils.parse(json['coins']);
//     diamonds = Utils.parse(json['diamonds']);
//     normalLevelId = Utils.parse(json['normal_level_id']);
//     wealthLevelId = Utils.parse(json['wealth_level_id']);
//     attractionLevelId = Utils.parse(json['attraction_level_id']);
//     // isDeleted = json['is_deleted'];
//     // googleId = json['google_id'];
//     // facebookId = json['facebook_id'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     // points = json['points'];
//     isChargeAgent = Utils.parse(json['is_charge_agent']);
//     chargingBalance = Utils.parse(json['charging_balance']);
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
//     data['gender'] = gender;
//     data['UID'] = uID;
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
//     // data['is_deleted'] = this.isDeleted;
//     // data['google_id'] = this.googleId;
//     // data['facebook_id'] = this.facebookId;
//     data['created_at'] = createdAt;
//     data['updated_at'] = updatedAt;
//     // data['points'] = this.points;
//     data['is_charge_agent'] = isChargeAgent;
//     data['charging_balance'] = chargingBalance;
//     return data;
//   }
// }
