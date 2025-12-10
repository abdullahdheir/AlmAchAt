import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/Router/pages.dart';
import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/Service/storage_controller.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/localization_service.dart';
import 'package:alma_chat/screen/splash/binding/splash_binding.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_branch_sdk/flutter_branch_sdk.dart';
import 'package:flutter_mentions/flutter_mentions.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:overlay_support/overlay_support.dart';
import 'init_notification.dart';

void main() async {
  WidgetsBinding bindings = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: bindings);
  
  ///check for validate sdk for deep link
  FlutterBranchSdk.validateSDKIntegration();

  await GetStorage.init();

  await Hive.initFlutter();
  await Hive.openBox<List<String>>('search');
  await InitNotification.init();
  // await Hive.openBox('room_gift');
  await initInjections();

  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp();
  }

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then(
    (value) => runApp(
      const MyApp(),
    ),
  );
  FlutterNativeSplash.remove();
}

// @pragma("vm:entry-point")
// void overlayMain(Room room) {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(
//     MaterialApp(
//       color: Colors.transparent,
//       debugShowCheckedModeBanner: false,
//       home: MinimizedScreen(room: room,),
//     ),
//   );
// }

// @pragma("vm:entry-point")
// void overlayMain() {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(
//     const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: MinimizedRoom(),
//     ),
//   );
// }

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    
    return Portal(
      child: OverlaySupport.global(
        child: GetMaterialApp(
          title: 'Alma',
          theme: lightTheme,
          initialRoute: AppRoute.SPLASH,
          initialBinding: SplashBinding(),
          getPages: pages,
          debugShowCheckedModeBanner: false,
          locale: Locale(StorageController().langName),
          translations: LocalizationService(),
        ),
      ),
    );
  }
}
