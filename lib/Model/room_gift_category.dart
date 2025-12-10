import 'package:alma_chat/Service/util.dart';

class RoomGiftCategory {
  int? id;
  String? nameEn;
  String? nameAr;
  String? icon;
  String? createdAt;
  String? updatedAt;

  RoomGiftCategory(
      {this.id, this.nameEn, this.nameAr,this.icon, this.createdAt, this.updatedAt});

  RoomGiftCategory.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    nameEn = json['name_en'];
    nameAr = json['name_ar'];
    icon = Utils.addStorageUrl(link: json['icon']);
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name_en'] = nameEn;
    data['name_ar'] = nameAr;
    data['icon']=icon;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}