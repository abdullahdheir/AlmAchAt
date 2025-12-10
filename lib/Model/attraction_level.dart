import '../Service/util.dart';

class AttractionLevel {
  int? id;
  String? name;
  int? min;
  int? max;
  int? step;
  List<AttractionPrize> prizes = [];
  String? createdAt;
  String? updatedAt;

  AttractionLevel(
      {this.id,
      this.name,
      this.min,
      this.max,
      this.step,
      this.createdAt,
      this.updatedAt});

  AttractionLevel.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    name = json['name'];
    min = Utils.parse(json['min']);
    max = Utils.parse(json['max']);
    step = Utils.parse(json['step']);
    prizes = getPrizes(json['prizes']);
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['min'] = min;
    data['max'] = max;
    data['step'] = step;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;

    return data;
  }

  getPrizes(data) {
    List<AttractionPrize> list = [];
    if (data != null) {
      for (var item in data) {
        AttractionPrize prize = AttractionPrize.fromJson(item);
        list.add(prize);
      }
    }
    return list;
  }
}

class AttractionPrize {
  String? type;
  String? image;
  int? duration;
  AttractionPrize.fromJson(Map data) {
    type = data['type'];
    image = Utils.addStorageUrl(link: data['image']);
    duration = Utils.parse(data['duration']);
  }
}
