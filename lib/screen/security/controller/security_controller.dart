import 'dart:async';
import 'dart:developer';

import 'package:alma_chat/Service/Router/routes.dart';
import 'package:freerasp/freerasp.dart';
import 'package:get/get.dart';

import '../screen/security_screen.dart';

class SecurityController extends GetxController {
  RxList checktexts = [].obs;
  final commonNote = "access denied".tr;

  final maxThreatsAllowed = 5;
  final currentThreatsCount = 0.obs;

  @override
  void onInit() {
    initDetector();
    super.onInit();
    checktexts.listen((p0) {
      if (checkIfAppInMaxThreats()) {
        log("SecurityController: $p0");
        print("SecurityController: $p0");
        goToAccessDeniedPage();
      }
    });
  }

  goToAccessDeniedPage() {
    if (!Get.currentRoute.contains(AppRoute.Security)) {
      Get.offAllNamed(AppRoute.Security);
    }
  }

  bool checkIfAppInMaxThreats() =>
      currentThreatsCount.value >= maxThreatsAllowed;

  void addThreatsValueToCurrentThreats(int value) {
    currentThreatsCount.value = currentThreatsCount.value + value;
  }

  Future initDetector() async {
    log("SecurityController: Start initDetector");

    const String sh256UploadKey =
        "B3:A8:9A:D3:88:F0:1C:5F:BD:09:59:A6:DE:DE:77:54:51:2D:33:FA:AF:34:0A:C8:E9:CE:F6:41:76:3F:12:6A";
    final String base64HashUploadKey =
        hashConverter.fromSha256toBase64(sh256UploadKey);

    const String sh256AppKey =
        "8F:02:3F:BB:8F:78:7A:33:9E:D0:6E:F0:4D:16:9A:90:A7:DF:50:4E:40:C2:38:C8:55:E0:A2:60:40:70:A1:14";
    final String base64HashAppKey =
        hashConverter.fromSha256toBase64(sh256AppKey);

    final config = TalsecConfig(
      /// For Android
      androidConfig: AndroidConfig(
        packageName: 'com.alma.alma_chat',
        signingCertHashes: [base64HashUploadKey, base64HashAppKey],
      ),
      watcherMail: 'almatest10@gmail.com',
      isProd: true,
    );

    final callback = ThreatCallback(
      // onAppIntegrity: () {
      //   checktexts.add("application's integrity is compromised.");
      //   addThreatsValueToCurrentThreats(5);
      // },
      // onObfuscationIssues: () {
      //   checktexts.add("application is not obfuscated.");
      //   addThreatsValueToCurrentThreats(2);
      // },
      // onDebug: () {
      //   log("SecurityController: onDebug");
      //   //  checks.value=true;
      // },
      // onDeviceBinding: () {
      //   checktexts.add("device binding is compromised.");
      //   addThreatsValueToCurrentThreats(2);
      // },
      // onHooks: () {
      //   checktexts.add("threat related dynamic hooking is detected.");
      //   addThreatsValueToCurrentThreats(5);
      // },
      // onPasscode: () {
      //   // checktexts.add("the device has not set any passcode ,$commonNote");
      // },
      // onPrivilegedAccess: () {
      //   checktexts.add("elevated rights are detected on device.");
      //   addThreatsValueToCurrentThreats(1);
      // },
      // onSecureHardwareNotAvailable: () {
      //   checktexts.add("secure hardware is not available on device.");
      //   addThreatsValueToCurrentThreats(1);
      // },
      // onSimulator: () {
      //   checktexts.add("running on simulator/emulator is detected.");
      //   addThreatsValueToCurrentThreats(3);
      // },
      // onUnofficialStore: () {
      //   checktexts.add(
      //       "application was installed from other source than app stores.");
      //   addThreatsValueToCurrentThreats(5);
      // },
    );

    log("SecurityController: $checktexts");
    print("SecurityController: $checktexts");

    // Attaching listener
    Talsec.instance.attachListener(callback);
    await Talsec.instance.start(config);
    log("SecurityController: End initDetector");
  }
}
