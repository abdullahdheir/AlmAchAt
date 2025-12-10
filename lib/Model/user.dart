import 'dart:convert';

import 'package:alma_chat/Model/agency.dart';
import 'package:alma_chat/Model/social_accounts.dart';
import 'package:alma_chat/Model/user_settings.dart';
import 'package:alma_chat/Service/util.dart';

import 'attraction_progress.dart';
import 'country.dart';
import 'vip.dart';

class User {
  int? id;
  String? firstName;
  String? lastName;
  String? accessToken; //to get from Either only
  int? phone;
  String? birth;
  int? countryId;
  String? gender;
  int? uID;
  String? profileImage;
  String? coverImage;
  String? nickname;
  String? bio;
  String? role;
  int? coins;
  int? diamonds;
  String? joinAgencyDate;
  int? agencyId;
  int? isDeleted;
  String? createdAt;
  String? updatedAt;
  int? isChargeAgent;
  int? chargingBalance;
  Country? country;
  bool? hasAgency;
  bool? islockedRoomSubscribed;
  bool? isDailyCheckDone;
  List<SocialAccount>? socialAccounts;
  int? visitors;
  int? followers;
  int? dailyUserLoginDay;
  int? followings;
  String? password;
  int? live = 0;
  int? sid;
  AttractionProgress? attractionProgress;
  Vip? vip;
  List<UserSetting>? settings;
  String? status;
  Agency? agency;
  String? sessionId;
  int? unreadMessagesCount;

  User.fromJson(Map json) {
    dailyUserLoginDay =  json["daily_user_login_day"];
    islockedRoomSubscribed = json["is_locked_room_subscribed"];
    sessionId = json['session_id'];
    id = Utils.parse(json['id']);
    firstName = json['first_name'];
    lastName = json['last_name'];
    coins = Utils.parse(json['coins']);
    unreadMessagesCount = Utils.parse(json['unreadMessagesCount']);
    uID = Utils.parse(json['UID']);
    phone = Utils.parse(json['phone']);
    live = Utils.parse(json['live']) ?? 0;
    countryId = Utils.parse(json['country_id']);
    profileImage = Utils.addStorageUrl(link: json['profile_image']);
    coverImage = Utils.addStorageUrl(link: json['cover_image']);
    diamonds = Utils.parse(json['diamonds']);
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    country =
        json['country'] != null ? Country.fromJson(json['country']) : null;
    birth = json['birth'];
    nickname = json['nickname'];
    isDailyCheckDone = json["is_daily_check_done"];
    bio = json['bio'];
    gender = json['gender'];
    joinAgencyDate = json['join_agency_date'];
    agencyId = Utils.parse(json['agency_id']);
    isDeleted = Utils.parse(json['is_deleted']);
    isChargeAgent = Utils.parse(json['is_charge_agent']);
    chargingBalance = Utils.parse(json['charging_balance']);
    socialAccounts = <SocialAccount>[];
    if (json['social_accounts'] != null) {
      json['social_accounts'].forEach((v) {
        socialAccounts?.add(SocialAccount.fromJson(v));
      });
    }
    visitors = Utils.parse(json['visitors']);
    followers = Utils.parse(json['followers']);
    followings = Utils.parse(json['followings']);
    hasAgency = json['agency'] != null ? true : false;
    agency = getAgency(json);
    settings = <UserSetting>[];
    if (json['settings'] != null) {
      json['settings'].forEach((v) {
        settings?.add(UserSetting.fromJson(v));
      });
    }

    attractionProgress = json['attraction_progress'] != null
        ? AttractionProgress.fromJson(json['attraction_progress'])
        : null;

    status = json['status'];
    vip = json['vip'] != null ? Vip.fromJson(json['vip']) : null;
  }

  User(
      {this.islockedRoomSubscribed,
      this.id,
      this.dailyUserLoginDay,
      this.firstName,
      this.isDailyCheckDone,
      this.lastName,
      this.accessToken,
      this.coins,
      this.uID,
      this.phone,
      this.countryId,
      this.gender,
      this.diamonds,
      this.createdAt,
      this.updatedAt,
      this.profileImage,
      this.coverImage,
      this.country,
      this.role,
      this.birth,
      this.nickname,
      this.bio,
      this.agencyId,
      this.followers,
      this.followings,
      this.isChargeAgent,
      this.isDeleted,
      this.chargingBalance,
      this.live,
      this.socialAccounts,
      this.visitors,
      this.password,
      this.hasAgency,
      this.sid,
      this.settings,
      this.vip,
      this.attractionProgress,
      this.agency,
      this.status,
      this.sessionId,
      this.joinAgencyDate});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['is_locked_room_subscribed'] = islockedRoomSubscribed;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['coins'] = coins;
    data['UID'] = uID;
    data['phone'] = phone;
    data['session_id'] = sessionId;
    data['country_id'] = countryId;
    data['gender'] = gender;
    data['profile_image'] = profileImage;
    data['cover_image'] = coverImage;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['diamonds'] = diamonds;
    if (country != null) {
      data['country'] = country!.toJson();
    }
    data['birth'] = birth;
    data['nickname'] = nickname;
    data['bio'] = bio;
    data['role'] = role;
    data['password'] = password;
    data['agency_id'] = agencyId;
    data['is_deleted'] = isDeleted;
    data['is_charge_agent'] = isChargeAgent;
    data['charging_balance'] = chargingBalance;
    data['social_accounts'] = socialAccounts;
    data['visitors'] = visitors;
    data['followers'] = followers;
    data['followings'] = followings;
    data['hasAgency'] = hasAgency;
      data["daily_user_login_day"]=   dailyUserLoginDay;
  data["is_locked_room_subscribed"]=  islockedRoomSubscribed ;
    data['agency'] = agency?.toJson();
    if (settings != null) {
      data['settings'] = settings?.map((v) => v.toJson()).toList();
    }
    if (attractionProgress != null) {
      data['attraction_progress'] = attractionProgress!.toJson();
    }
    data['status'] = status;
    // if(vip!=null){
    //   data['vip'] = vip!.toJson();
    // }
    data['join_host_date'] = joinAgencyDate;
    return data;
  }

  getAgency(json) {
    if (json['agency'] != null) return Agency.fromJson(json['agency']);
    if (json['hosted_agency'] != null) {
      return Agency.fromJson(json['hosted_agency']);
    }
    return null;
  }

  String get userToString => jsonEncode(toJson());

  User deepCopy({User? newUser}) {
    return User(
        dailyUserLoginDay: newUser?.dailyUserLoginDay,
        isDailyCheckDone: newUser?.isDailyCheckDone,
        sessionId:newUser?.sessionId ,
        id: newUser?.id,
        firstName: newUser?.firstName,
        lastName: newUser?.lastName,
        accessToken: newUser?.accessToken,
        phone: newUser?.phone,
        birth: newUser?.birth,
        countryId: newUser?.countryId,
        gender: newUser?.gender,
        uID: newUser?.uID,
        profileImage: newUser?.profileImage,
        coverImage: newUser?.coverImage,
        nickname: newUser?.nickname,
        bio: newUser?.bio,
        role: newUser?.role,
        coins: newUser?.coins,
        diamonds: newUser?.diamonds,
        agencyId: newUser?.agencyId,
        isDeleted: newUser?.isDeleted,
        createdAt: newUser?.createdAt,
        updatedAt: newUser?.updatedAt,
        joinAgencyDate: newUser?.joinAgencyDate,
        isChargeAgent: newUser?.isChargeAgent,
        chargingBalance: newUser?.chargingBalance,
        country: newUser?.country,
        hasAgency: newUser?.hasAgency,
        socialAccounts: newUser?.socialAccounts,
        visitors: newUser?.visitors,
        followers: newUser?.followers,
        followings: newUser?.followings,
        password: newUser?.password,
        live: newUser?.live,
        sid: newUser?.sid,
        settings: newUser?.settings,
        attractionProgress: newUser?.attractionProgress,
        status: newUser?.status,
        vip: newUser?.vip,
        
        agency: agency);
  }

  bool isEmpty() {
    if (uID == null || firstName == null || lastName == null) return true;
    return false;
  }

  @override
  String toString() {
    return 'User(id: $id, firstName: $firstName, lastName: $lastName, phone: $phone, birth: $birth, countryId: $countryId, gender: $gender, uID: $uID, profileImage: $profileImage, coverImage: $coverImage, nickname: $nickname, bio: $bio, role: $role, coins: $coins, diamonds: $diamonds, joinAgencyDate: $joinAgencyDate, agencyId: $agencyId, isDeleted: $isDeleted, createdAt: $createdAt, updatedAt: $updatedAt, isChargeAgent: $isChargeAgent, chargingBalance: $chargingBalance, country: $country, hasAgency: $hasAgency, socialAccounts: $socialAccounts, visitors: $visitors, followers: $followers, followings: $followings, password: $password, live: $live, sid: $sid, attractionProgress: $attractionProgress, vip: $vip, settings: $settings, status: $status, agency: $agency, unreadMessagesCount: $unreadMessagesCount)';
  }
}

class Role {
  String? nameAr;
  String? nameEn;
  String? guardName;
  Role.fromJson(Map data)
      : nameAr = data['name_ar'],
        nameEn = data['name_en'],
        guardName = data['guard_name'];
}
