import 'package:alma_chat/Model/agency.dart';
import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Service/util.dart';

class Request {
  int? id;
  int? agencyId;
  int? userId;
  String? type;
  String? status;
  String? createdAt;
  String? updatedAt;
  Agency? agency;
  User? user;

  Request(

      {this.id,
      this.agency,
      this.agencyId,
      this.userId,
      this.type,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.user});

  Request.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    agency = Agency.fromJson(json["agency"]);
    agencyId = Utils.parse(json['agency_id']);
    userId = Utils.parse(json['user_id']);
    type = json['type'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['agency_id'] = agencyId;
    data['user_id'] = userId;
    data['type'] = type;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}
