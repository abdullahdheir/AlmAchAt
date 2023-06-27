import 'dart:async';

import 'package:freerasp/freerasp.dart';
import 'package:get/get.dart';

import '../screen/Denied_access.dart';

class SecurityController extends GetxController {
  RxList checktexts = [].obs;
  final commonNote = "access denied".tr;
  @override
  void onInit() {
    initDetector().then((value) => null);
    super.onInit();
  }

  goToAccessDeniedPage() {
    Get.offAll(const DeniedAccess());
  }

  Future initDetector() async {
    String sh256 =
        "B3:A8:9A:D3:88:F0:1C:5F:BD:09:59:A6:DE:DE:77:54:51:2D:33:FA:AF:34:0A:C8:E9:CE:F6:41:76:3F:12:6A";
    String base64Hash = hashConverter.fromSha256toBase64(sh256);
    // ignore: unused_local_variable
    final config = TalsecConfig(
      /// For Android
      androidConfig: AndroidConfig(
        packageName: 'com.alma.alma_chat',
        signingCertHashes: [base64Hash],
        supportedStores: ['adb'],
      ),

      /// For iOS

      watcherMail: 'almatest10@gmail.com',
      isProd: false,
    );

    final callback = ThreatCallback(onAppIntegrity: () {
      checktexts.add("application's integrity is compromised ,$commonNote");

      goToAccessDeniedPage();
    }, onObfuscationIssues: () {
      checktexts.add("application is not obfuscated ,$commonNote");

      goToAccessDeniedPage();
    }, onDebug: () {
      //  checks.value=true;
    }, onDeviceBinding: () {
      checktexts.add("device binding is compromised ,$commonNote");
      goToAccessDeniedPage();
    }, onHooks: () {
      checktexts.add("threat related dynamic hooking is detected ,$commonNote");
      goToAccessDeniedPage();
    }, onPasscode: () {
      checktexts.add("the device has not set any passcode ,$commonNote");
      goToAccessDeniedPage();
    }, onPrivilegedAccess: () {
      checktexts.add("elevated rights are detected on device ,$commonNote");
      goToAccessDeniedPage();
    }, onSecureHardwareNotAvailable: () {
      checktexts.add("secure hardware is not available on device ,$commonNote");
      goToAccessDeniedPage();
    }, onSimulator: () {
      checktexts.add("running on simulator/emulator is detected ,$commonNote");
      goToAccessDeniedPage();
    }, onUnofficialStore: () {
      checktexts.add(
          "application was installed from other source then set one in the Talsec SDK ,$commonNote");
      goToAccessDeniedPage();
    });

    // Attaching listener
    Talsec.instance.attachListener(callback);
    await Talsec.instance.start(config);
  }
}
