import '../Service/util.dart';

class FrequentGifts {
  int? count;
  int? id;
  String? nameAr;
  String? nameEn;
  String? image;
  int? price;
  int? categoryId;
  String? createdAt;
  String? updatedAt;

  FrequentGifts(
      {this.count,
      this.id,
      this.nameAr,
      this.nameEn,
      this.image,
      this.price,
      this.categoryId,
      this.createdAt,
      this.updatedAt});

  FrequentGifts.fromJson(Map<String, dynamic> json) {
    count = Utils.parse(json['count']);
    id = Utils.parse(json['id']);
    nameAr = json['name_ar'];
    nameEn = json['name_en'];
    image = Utils.addStorageUrl(link: json['image']);
    price = Utils.parse(json['price']);
    categoryId = Utils.parse(json['category_id']);
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['count'] = count;
    data['id'] = id;
    data['name_ar'] = nameAr;
    data['name_en'] = nameEn;
    data['image'] = image;
    data['price'] = price;
    data['category_id'] = categoryId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
