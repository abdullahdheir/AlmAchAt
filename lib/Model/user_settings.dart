import 'package:alma_chat/Service/util.dart';

class UserSetting {
  int? id;
  String? key;
  String? value;
  int? userId;
  int? storeProductId;
  int? vipId;
  String? expireAt;
  String? createdAt;
  String? updatedAt;
  int? bagId;

  UserSetting(
      {this.id,
      this.key,
      this.value,
      this.userId,
      this.storeProductId,
      this.vipId,
      this.bagId,
      this.expireAt,
      this.createdAt,
      this.updatedAt});

  UserSetting.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    key = json['key'];
    value = Utils.addStorageUrl(link: json['value']);
    userId = Utils.parse(json['user_id']);
    storeProductId = Utils.parse(json['store_product_id']);
    vipId = Utils.parse(json['vip_id']);
    bagId = Utils.parse(json['bag_id']);
    expireAt = json['expire_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['key'] = key;
    data['value'] = value;
    data['user_id'] = userId;
    data['store_product_id'] = storeProductId;
    data['vip_id'] = vipId;
    data['bag_id']=bagId;
    data['expire_at'] = expireAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
