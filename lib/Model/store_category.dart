import '../Service/util.dart';

class StoreCategory {
  int? id;
  String? nameAr;
  String? nameEn;
  String? createdAt;
  String? updatedAt;

  StoreCategory(
      this.id, this.nameAr, this.nameEn, this.createdAt, this.updatedAt);

  StoreCategory.fromJson(Map data)
      : id = Utils.parse(data['id']),
        nameAr = data['name_ar'],
        nameEn = data['name_en'],
        createdAt = data['created_at'],
        updatedAt = data['updated_at'];
}
