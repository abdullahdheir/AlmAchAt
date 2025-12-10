class Notification {
  int? id;
  int? userId;
  String? image;
  String? message;
  int? isRead;
  String? createdAt;
  String? updatedAt;

  Notification(
      {this.id,
      this.userId,
      this.image,
      this.message,
      this.isRead,
      this.createdAt,
      this.updatedAt});

  Notification.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    image = json['image'];
    message = json['message'];
    isRead = json['is_read'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['user_id'] = userId;
    data['image'] = image;
    data['message'] = message;
    data['is_read'] = isRead;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
