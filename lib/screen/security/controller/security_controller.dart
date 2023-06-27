import 'dart:async';
import 'dart:developer';

import 'package:freerasp/freerasp.dart';
import 'package:get/get.dart';

import '../screen/Denied_access.dart';

class SecurityController extends GetxController {
  RxList checktexts = [].obs;
  final commonNote = "access denied".tr;

  @override
  void onInit() {
    initDetector();
    super.onInit();
    checktexts.listen((p0) {
      if (p0.isNotEmpty) {
        goToAccessDeniedPage();
      }
    });
  }

  goToAccessDeniedPage() {
    Get.offAll(const DeniedAccess());
  }

  Future initDetector() async {
    log("SecurityController: Start initDetector");

    String sh256 =
        "B3:A8:9A:D3:88:F0:1C:5F:BD:09:59:A6:DE:DE:77:54:51:2D:33:FA:AF:34:0A:C8:E9:CE:F6:41:76:3F:12:6A";
    String base64Hash = hashConverter.fromSha256toBase64(sh256);
    final config = TalsecConfig(
      /// For Android
      androidConfig: AndroidConfig(
        packageName: 'com.alma.alma_chat',
        signingCertHashes: [base64Hash],
        supportedStores: ['adb'],
      ),
      watcherMail: 'almatest10@gmail.com',
      isProd: true,
    );

    final callback = ThreatCallback(
      onAppIntegrity: () {
        checktexts.add("application's integrity is compromised ,$commonNote");
      },
      onObfuscationIssues: () {
        checktexts.add("application is not obfuscated ,$commonNote");
      },
      onDebug: () {
        log("SecurityController: onDebug");
        //  checks.value=true;
      },
      onDeviceBinding: () {
        checktexts.add("device binding is compromised ,$commonNote");
      },
      onHooks: () {
        checktexts
            .add("threat related dynamic hooking is detected ,$commonNote");
      },
      onPasscode: () {
        checktexts.add("the device has not set any passcode ,$commonNote");
      },
      onPrivilegedAccess: () {
        checktexts.add("elevated rights are detected on device ,$commonNote");
      },
      onSecureHardwareNotAvailable: () {
        checktexts
            .add("secure hardware is not available on device ,$commonNote");
      },
      onSimulator: () {
        checktexts
            .add("running on simulator/emulator is detected ,$commonNote");
      },
      onUnofficialStore: () {
        checktexts.add(
            "application was installed from other source then set one in the Talsec SDK ,$commonNote");
      },
    );

    log("SecurityController: $checktexts");

    // Attaching listener
    Talsec.instance.attachListener(callback);
    await Talsec.instance.start(config);
    log("SecurityController: End initDetector");
  }
}
