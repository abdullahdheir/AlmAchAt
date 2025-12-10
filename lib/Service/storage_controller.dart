import 'package:alma_chat/Service/Config/urls.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StorageController {
  static StorageController? _instance;

  factory StorageController() => _instance ??= StorageController._();

  StorageController._();

  final _lang =
      ReadWriteValue(Constants.langKey, Get.deviceLocale!.languageCode);
  final _accessToken = ReadWriteValue(Constants.accessToken, '');
  final _userId = ReadWriteValue(Constants.userId, 059);
  final _user = ReadWriteValue(Constants.userKey, '');

  // final _theme = ReadWriteValue(Constants.themeKey, ThemeColor.light.name);
  String get accessToken => _accessToken.val;

  String get user => _user.val;
  int get userId => _userId.val;
  String get langName => _lang.val;

  // String get langCode => langName;

  bool get hasLang => _lang.val.isNotEmpty;

  // bool get langArabic => _lang.val == 'ar';

  // bool get langEnglish => _lang.val == 'en';

  set accessToken(String val) => _accessToken.val = val;
  set userId(int data) => _userId.val = data;
  set user(data) => _user.val = data;

  set lang(String value) => _lang.val = value;

  void removeAll() {
    _accessToken.val = '';
    _user.val = '';
    _userId.val = 0;
  }
}
