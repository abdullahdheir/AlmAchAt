import '../Service/util.dart';
import 'agency.dart';

class Invite {
  int? id;
  int? agencyId;
  int? userId;
  String? type;
  String? status;
  String? createdAt;
  String? updatedAt;
  Agency? agency;

  Invite(
      {this.id,
      this.agencyId,
      this.userId,
      this.type,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.agency});

  Invite.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    agencyId = Utils.parse(json['agency_id']);
    userId = Utils.parse(json['user_id']);
    type = json['type'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    agency = json['agency'] != null ? Agency.fromJson(json['agency']) : null;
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
    if (agency != null) {
      data['agency'] = agency!.toJson();
    }
    return data;
  }
}
