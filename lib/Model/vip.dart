import 'package:alma_chat/Service/Config/urls.dart';
import 'package:alma_chat/Service/util.dart';

class Vip {
  int? id;
  int? priority;
  int? target;
  int? duration;
  List<Privilege> privileges = [];

  Vip({this.duration, this.id, this.priority, this.target});

  Vip.fromJson(Map data) {
    id = Utils.parse(data['id']);
    priority = Utils.parse(data['priority']);
    target = Utils.parse(data['target']);
    duration = Utils.parse(data['duration']);
    privileges = bindPrivileges(data['privileges']);
  }

  bindPrivileges(privileges) {
    List<Privilege> list = [];
    if (privileges != null) {
      for (final item in privileges) {
        Privilege privilege = Privilege.fromJson(item);
        list.add(privilege);
      }
    }
    return list;
  }
}

class Privilege {
  int? id;
  String? nameAr;
  String? nameEn;
  String? descriptionAr;
  String? descriptionEn;
  String? image;
  String? guardName;
  Privilege(
      {this.id,
      this.descriptionAr,
      this.descriptionEn,
      this.image,
      this.nameAr,
      this.nameEn,
      this.guardName});

  Privilege.fromJson(Map data) {
    id = Utils.parse(data['id']);
    nameAr = data['name_ar'];
    nameEn = data['name_en'];
    descriptionAr = data['description_ar'];
    descriptionEn = data['description_en'];
    image = getImageUrl(data['image']);
    guardName = data['guard_name'];
  }

  getImageUrl(url) {
    return url != null ? '$STORAGE_URL$url' : null;
  }
}
