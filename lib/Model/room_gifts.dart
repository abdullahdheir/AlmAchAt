import 'package:alma_chat/Service/util.dart';
import 'package:hive/hive.dart';

@HiveType(typeId: 0)
class RoomGifts extends HiveObject {
  @HiveField(0)
  int? id;
  @HiveField(1)
  String? nameAr;
  @HiveField(2)
  String? nameEn;
  @HiveField(3)
  String? image;
  @HiveField(4)
  int? price;
  @HiveField(5)
  int? categoryId;
  @HiveField(6)
  String? createdAt;
  @HiveField(7)
  String? updatedAt;
  @HiveField(8)
  String? gif;

  RoomGifts({
    this.id,
    this.nameAr,
    this.nameEn,
    this.image,
    this.price,
    this.categoryId,
    this.createdAt,
    this.updatedAt,
    this.gif,
  });

  RoomGifts.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    nameAr = json['name_ar'];
    nameEn = json['name_en'];
    image = Utils.addStorageUrl(link: json['image']);
    price = Utils.parse(json['price']);
    categoryId = Utils.parse(json['category_id']);
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    gif = Utils.addStorageUrl(link: json['gif']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name_ar'] = nameAr;
    data['name_en'] = nameEn;
    data['image'] = image;
    data['price'] = price;
    data['category_id'] = categoryId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['gif'] = gif;
    return data;
  }

  RoomGifts deepCopy({RoomGifts? roomGift}) {
    return RoomGifts(
      id: roomGift?.id ?? id,
      nameAr: roomGift?.nameAr ?? nameAr,
      nameEn: roomGift?.nameEn ?? nameEn,
      image: roomGift?.image ?? image,
      price: roomGift?.price ?? price,
      categoryId: roomGift?.categoryId ?? categoryId,
      gif: roomGift?.gif ?? gif,
      createdAt: roomGift?.createdAt ?? createdAt,
      updatedAt: roomGift?.updatedAt ?? updatedAt,
    );
  }
}

class RoomGiftAdapter extends TypeAdapter<RoomGifts> {
  @override
  RoomGifts read(BinaryReader reader) {
    // TODO: implement read
    throw UnimplementedError();
  }

  @override
  // TODO: implement typeId
  int get typeId => throw UnimplementedError();

  @override
  void write(BinaryWriter writer, RoomGifts obj) {
    // TODO: implement write
  }
}
