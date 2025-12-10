import 'dart:async';

import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Repository/auth_repository.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/injections.dart' as di;
import 'package:alma_chat/screen/private_messages/outer/controller/chats_controller.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Service/Debug/print.dart';
import '../../Service/Router/routes.dart';
import '../../Service/google_auth.dart';
import '../../Service/storage_controller.dart';

class AuthController extends GetxController {
  final AuthRepository authRepository;
  final StorageController storageController;
  AuthController(
      {required this.authRepository, required this.storageController});

  Future<Either<User, Failure>> login(phone, password) async {
    return await authRepository.login(phone, password);
  }

  Future<Either<User, Failure>> signup(
      firstName, lastName, password, countryId, phone, gender) async {
    return await authRepository.signup(
        firstName, lastName, password, countryId, phone, gender);
  }

  Future<Either<Map<dynamic, dynamic>, Failure>> _getRefreshToken() async {
    return await authRepository.refreshToken();
  }

  socialEntry({required String socialProvider}) async {
    String? socialToken;
    if (socialProvider == 'google') {
      socialToken = await GoogleAuth().signInWithGoogle();
      log('google:$socialToken');
    } else {
      final LoginResult result =
          await FacebookAuth.instance.login(permissions: ['public_profile']);

      if (result.status == LoginStatus.success) {
        // you are logged
        final AccessToken accessToken = result.accessToken!;
        log('facebook auth:${accessToken.token}');
        socialToken = accessToken.token;
      } else {
        log(result.status);
        log(result.message);
      }
    }

    if (socialToken == null) {
      Utils.showToast('error in social media entrance'.tr);
    } else {
      Utils.openLoadingDialog();
      final res = await authRepository.getInfoFromSocialToken(
          socialToken: socialToken,
          socialProvider: socialProvider,
          auth: false);
      print(res);
      Get.back();
      res.fold((userData) async {
        log('${userData?.id} ${userData?.country?.nameEn}');
        AppController appCont = Get.find<AppController>();
        appCont.updateUser(newUser: userData);
         final sharedoref = await SharedPreferences.getInstance();
      sharedoref.setString("accessToken", socialToken!);
      sharedoref.setInt("userId", userData!.id!);
       await  Utils. storeString( userData.accessToken!,userData.id!);
        storageController.accessToken = userData.accessToken!;
        appCont.token.value = userData.accessToken!;
        await appCont.closeConnection();
        await appCont.connect();
        await di.sl.reset(dispose: true);
        await initInjections();
        if (userData.countryId != null) {
          GoogleAuth().signOutGoogle();
          Get.offAllNamed(AppRoute.MAIN_HOME);
        } else {
          Get.offAllNamed(AppRoute.COMPLETE_INFO, arguments: [
            userData.firstName,
            userData.lastName,
          ]);
        }
      }, (r) {
        print(r.type);
        
        if (r.message == null) return;
        Utils.showToast(r.message!);
      });
    }
  }

  refreshToken() async {
    final res = await _getRefreshToken();
    res.fold((l) {
      StorageController().accessToken = l['token'];
    }, (r) {
      //Utils.openSnackBar(title: 'refresh token error', message: r.message!);
    });
  }
}
