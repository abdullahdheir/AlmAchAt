class About{

  int? id;
  String? key;
  String? value;
  String? createdAt;
  String? updatedAt;

  About({this.id, this.key, this.value, this.createdAt, this.updatedAt});
  About.fromJson(Map<String, dynamic> data) {
    id = data['id'];
    key = data['key'];
    value = data['value'];
    createdAt = data['created_at'];
    updatedAt = data['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['key'] = key;
    data['value'] = value;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}