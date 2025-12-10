import '../Service/util.dart';

class StoreProduct {
  int? id;
  int? categoryId;
  String? type;
  String? nameAr;
  String? nameEn;
  String? image;
  String? categoryName;
  String? icon;
  double? price;
  int? period;
  String? createdAt;
  String? updatedAt;

  StoreProduct();

  StoreProduct.fromJson(Map data)
      : id = Utils.parse(data['id']),
        categoryId = Utils.parse(data['store_category_id']),
        type = data['type'],
        categoryName = data['category_name'],
        nameAr = data['name_ar'],
        nameEn = data['name_en'],
        image = Utils.addStorageUrl(link: data['image']),
        icon = Utils.addStorageUrl(link: data['icon']),
        price = data['price'] != null
            ? double.parse(data['price'].toString())
            : null,
        period = Utils.parse(data['period']),
        createdAt = data['created_at'],
        updatedAt = data['updated_at'];

// Map<String, dynamic> toJson() {
//   Map<String, dynamic> data = {};
//   data['id'] = id;
//   data['store_category_id'] = categoryId;
//   data['type'] = type;
//   data['name_ar'] = nameAr;
//   data['name_en'] = nameEn;
//   data['image'] = image;
//   data['price'] = price;
//   data['period'] = period;
//   return data;
// }
}
