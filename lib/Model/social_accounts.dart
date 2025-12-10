import 'package:alma_chat/Service/util.dart';

class SocialAccount {
  int? id;
  int? userId;
  String? socialId;
  String? socialName;
  String? socialProvider;
  String? createdAt;
  String? updatedAt;

  SocialAccount(
      {this.id,
        this.userId,
        this.socialId,
        this.socialName,
        this.socialProvider,
        this.createdAt,
        this.updatedAt});

  SocialAccount.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    userId = Utils.parse(json['user_id']);
    socialId = json['social_id'];
    socialName = json['social_name'];
    socialProvider = json['social_provider'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['social_id'] = socialId;
    data['social_name'] = socialName;
    data['social_provider'] = socialProvider;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}