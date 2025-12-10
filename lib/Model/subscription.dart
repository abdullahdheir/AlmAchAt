class Subscription {
 final int id;
  final int? expiredAt;
 final double price;
final  double discount;
final  double priceAfterDiscount;
final  int type;

Subscription({
   
  required this.expiredAt,
  required this.priceAfterDiscount,
  required this.id, required this.discount , required this.price , required this.type});

factory  Subscription.fromJson(Map json){
return Subscription(
  expiredAt: json["offer_expired_at"],
 id:  json["id"],
  price:  json["price"].toDouble(),
  priceAfterDiscount:  json["price_after_discount"].toDouble(),
   discount:  json["discounted_price"].toDouble(),
    type:  json["type"],
);
}
}