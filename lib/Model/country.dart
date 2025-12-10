import 'dart:convert';

import '../Service/util.dart';

class Country {
  int? id;
  String? nameAr;
  String? nameEn;
  String? flag;
  int? phoneCode;
  Country({this.id, this.nameAr, this.nameEn, this.flag, this.phoneCode});
  Country.fromJson(Map<String, dynamic> data)
      : id = Utils.parse(data['id']),
        nameAr = data['name_ar'],
        nameEn = data['name_en'],
        phoneCode = Utils.parse(data['phone_code']),
        flag = data['flag'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name_ar'] = nameAr;
    data['name_en'] = nameEn;
    data['phone_code'] = phoneCode;
    data['flag'] = flag;
    // data['created_at'] = this.createdAt;
    // data['updated_at'] = this.updatedAt;
    return data;
  }

  String get countryToString => jsonEncode(toJson());
}

class CountryStatistics {
  int? rooms;
  int? members;
  int? liveMembers;
  CountryStatistics({
    this.rooms,
    this.members,
    this.liveMembers,
  });
  CountryStatistics.fromJson(Map<String,dynamic> data){
    rooms = Utils.parse(data['rooms']);
    members = Utils.parse(data['members']);
    liveMembers = Utils.parse(data['live_members']);
  }
  Map<String,dynamic> toJson(){
    Map<String,dynamic> data = {};
    data['rooms']= rooms;
    data['members'] = members;
    data['live_members'] = liveMembers;
    return data;
  }
}
