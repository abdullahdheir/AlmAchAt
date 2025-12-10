// import 'package:alma_chat/Model/store_product.dart';
//
// import '../Service/Config/urls.dart';
//
// import '../Service/util.dart';
//
// class OrderProduct {
//   int? id;
//   int? userId;
//   int? productId;
//   double? price;
//   int? expireAt;
//   String? createdAt;
//   String? updatedAt;
//   int? storeCategoryId;
//   String? type;
//   String? nameAr;
//   String? nameEn;
//   String? image;
//   int? period;
//   StoreProduct? product;
//   int? isGift;
//
//   OrderProduct();
//
//   OrderProduct.fromJson(Map data)
//       : id = Utils.parse(data['id']),
//         isGift = Utils.parse(data['is_gift']),
//         userId = Utils.parse(data['user_id']),
//         productId = Utils.parse(data['product_id']),
//         price = data['price'] != null
//             ? double.parse(data['price'].toString())
//             : null,
//         expireAt = Utils.parse(data['expire_at']),
//         createdAt = data['created_at'],
//         updatedAt = data['updated_at'],
//         storeCategoryId = Utils.parse(data['store_category_id']),
//         type = data['type'],
//         nameAr = data['name_ar'],
//         nameEn = data['name_en'],
//         image = Utils.addStorageUrl(link: data['image']),
//         period = Utils.parse(data['period']),
//         product = data['product'] != null
//             ? StoreProduct.fromJson(data['product'])
//             : null;
// }
