class ChargingAmount {
  int? id;
  String? titleAr;
  String? titleEn;
  int? price;
  int? coins;
  int? discount;
  String? createdAt;
  String? updatedAt;

  ChargingAmount(
      {this.id,
      this.titleAr,
      this.titleEn,
      this.price,
      this.coins,
      this.discount,
      this.createdAt,
      this.updatedAt});

  ChargingAmount.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    titleAr = json['title_ar'];
    titleEn = json['title_en'];
    price = json['price'];
    coins = json['coins'];
    discount = json['discount'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title_ar'] = titleAr;
    data['title_en'] = titleEn;
    data['price'] = price;
    data['coins'] = coins;
    data['discount'] = discount;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
