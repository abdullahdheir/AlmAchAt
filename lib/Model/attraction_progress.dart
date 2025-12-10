import 'package:alma_chat/Service/util.dart';

import 'attraction_level.dart';

class AttractionProgress {
  int? id;
  int? userId;
  int? attractionLevelId;
  int? progress;
  int? currentLevel;
  String? createdAt;
  String? updatedAt;
  AttractionLevel? attractionLevel;

  AttractionProgress(
      {this.id,
      this.userId,
      this.attractionLevelId,
      this.progress,
      this.currentLevel,
      this.createdAt,
      this.updatedAt,
      this.attractionLevel});

  AttractionProgress.fromJson(Map<String, dynamic> json) {
    id = Utils.parse(json['id']);
    userId = Utils.parse(json['user_id']);
    attractionLevelId = Utils.parse(json['attraction_level_id']);
    progress = Utils.parse(json['progress']);
    currentLevel = Utils.parse(json['current_level']);
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];


    attractionLevel = json['attraction_level'] != null
        ? AttractionLevel.fromJson(json['attraction_level'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['attraction_level_id'] = attractionLevelId;
    data['progress'] = progress;
    data['current_level'] = currentLevel;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (attractionLevel != null) {
      data['attraction_level'] = attractionLevel!.toJson();
    }
    return data;
  }
}
