import 'package:alma_chat/Model/store_product.dart';
import 'package:alma_chat/Service/util.dart';

class BagProduct {
  int? id;
  String? expireAt;
  int? canSend;
  int? userId;
  String? createdAt;
  String? updatedAt;
  StoreProduct? product;

  BagProduct({this.id,
    this.expireAt,
    this.canSend,
    this.userId,
    this.createdAt,
    this.updatedAt,
    this.product});

  BagProduct.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    expireAt = json['expire_at'];
    canSend = Utils.parse(json['can_send']);
    userId = Utils.parse(json['user_id']);
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    product =
    json['items'] != null ? StoreProduct.fromJson(json['items']) : null;
  }

// Map<String, dynamic> toJson() {
//   final Map<String, dynamic> data = <String, dynamic>{};
//   data['id'] = id;
//   data['expire_at'] = expireAt;
//   data['can_send'] = canSend;
//   data['user_id'] = userId;
//   data['created_at'] = createdAt;
//   data['updated_at'] = updatedAt;
//   if (items != null) {
//     data['items'] = items!.toJson();
//   }
//   return data;
// }
}