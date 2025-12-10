import 'dart:ui';

import 'package:get/get.dart';

import 'Service/lang/ar_AR.dart';
import 'Service/lang/en_US.dart';
import 'Service/storage_controller.dart';

class LocalizationService extends Translations {
  static get locale {
    String lan = StorageController().langName;
    return getLocaleFromLanguage(lan);
  }

  static const fallbackLocale = Locale('en', 'US');

  static final langs = [
    'English',
    'العربية',
  ];

  static final locales = [
    const Locale('en', 'US'),
    const Locale('ar'),
  ];

  @override
  Map<String, Map<String, String>> get keys => {'en_US': enUS, 'ar_AR': arAR};

  static void changeLocale(String lang) {
    final locale = getLocaleFromLanguage(lang);
    Get.updateLocale(locale);
    //StorageController().lang = lang;
  }

  static Locale getLocaleFromLanguage(String lang) {
    for (int i = 0; i < langs.length; i++) {
      if (lang == langs[i]) return locales[i];
    }
    return Get.locale ?? const Locale('ar');
  }
}
