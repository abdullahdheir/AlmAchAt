import 'package:alma_chat/Service/util.dart';

class AddsBanner {
  int? id;
  String? type;
  String? data;
  String? image;
  String? createdAt;
  String? updatedAt;

  AddsBanner(
      {this.id,
      this.type,
      this.data,
      this.image,
      this.createdAt,
      this.updatedAt});

  AddsBanner.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    type = json['type'];
    data = json['data'];
    image = Utils.addStorageUrl(link: json['image']);
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['data'] = this.data;
    data['image'] = image;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
