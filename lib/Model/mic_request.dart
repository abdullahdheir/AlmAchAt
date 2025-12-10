import 'package:alma_chat/Model/user.dart';

class MicRequest {
  int? id;
  int? userId;
  int? roomId;
  int? micIndex;
  String? status;
  String? createdAt;
  String? updatedat;
  User? user;

  MicRequest(
      {this.id,
      this.userId,
      this.roomId,
      this.status,
      this.createdAt,
      this.updatedat,
      this.user,
      this.micIndex});
  MicRequest.fromJson(Map<String, dynamic> data,Map<String, dynamic>? userdata) {
    id = data['id'];
    userId = data['user_id'];
    roomId = data['room_id'];
    status = data['status'];
    user = userdata!=null? User.fromJson(userdata):User.fromJson(data['user']);
    createdAt = data['created_at'];
    updatedat = data['updated_at'];
    micIndex = data['mic_index'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['user_id'] = userId;
    data['room_id'] = roomId;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedat;
    data['mic_index'] = micIndex;
    return data;
  }

  MicRequest copyWith({
    int? id,
    int? userId,
    int? roomId,
    int? micIndex,
    String? status,
    String? createdAt,
    String? updatedat,
    User? user,
  }) {
    return MicRequest(
      roomId: roomId ?? this.roomId,
      user: user ?? this.user,
      createdAt: createdAt ?? this.createdAt,
      updatedat: updatedat ?? this.updatedat,
      id: id ?? this.id,
      status: status ?? this.status,
      micIndex: micIndex ?? this.micIndex,
      userId: userId ?? this.userId,
    );
  }
}
