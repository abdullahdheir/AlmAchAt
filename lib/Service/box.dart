import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Boxes {
  static Box<List<String>> getSearchHistory() {
    return Hive.box<List<String>>('search');
  }

  static Box<List<String>> getGiftGifs() {
    return Hive.box<List<String>>('roomGiftGifs');
  }
}
