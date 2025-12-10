import 'package:alma_chat/Repository/auth_repository.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/storage_controller.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/auth/login/controller/login_controller.dart';
import 'package:alma_chat/screen/settings/widgets/password_expansion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:get/get.dart';

import '../../../Model/country.dart';
import '../../../Model/social_accounts.dart';
import '../../../Model/user.dart';
import '../../../Repository/user_repository.dart';
import '../../../Service/google_auth.dart';
import '../../../Service/util.dart';
import '../model/expansion_data.dart';
import '../widgets/container_widget.dart';
import '../widgets/security_widget.dart';

class SettingsController extends GetxController {
  final AuthRepository authRepository;
  SettingsController(this.authRepository);
  RxString language = StorageController().langName.obs;
  RxBool countryName = false.obs;
  RxBool activeStatus = false.obs;
  RxBool privateAccount = false.obs;
  RxBool loadingBlocked = true.obs;
  final appController = Get.find<AppController>();
  RxList<Country?> allCountries = <Country?>[].obs;
  RxList<User?> blockedUsers = <User?>[].obs;
  final Rx<Country?> _selectedCountry = Country().obs;

  Country? get selectedCountry => _selectedCountry.value;

  final RxInt _countryId = 0.obs;

  int get countryId => _countryId.value;

  final oldController = TextEditingController();
  final newController = TextEditingController();
  RxBool newVisible = false.obs;
  final confirmController = TextEditingController();
  RxBool confirmVisible = false.obs;
  final formKey = GlobalKey<FormState>();

  final logoutController = Get.find<LoginController>();
  late List<ExpansionData> expansionItems;
  RxBool googleConnected = false.obs;
  RxBool facebookConnected = false.obs;

  selectCountry(value) {
    for (var item in allCountries) {
      if (item!.id! == int.parse(value)) {
        _selectedCountry.value = item;
        _countryId.value = item.id!;
      }
    }
  }

  @override
  void onInit() {
    updateLinkedAccounts();
    allCountries.value = appController.allCountries;
    _countryId.value = appController.user!.countryId ?? 1;
    expansionItems = [
      ExpansionData(
          ContainerWidget(
            SecurityWidget(
                'assets/images/change_password.png', 'change password'.tr, () {
              return null;
            }),
          ),
          const PasswordExpansion(),
          false.obs),
    ];
    super.onInit();
  }

  linkSocialAccount({required String socialProvider}) async {
    late String? socialToken;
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
      Utils.showToast('error in link'.tr);
    } else {
      Utils.openLoadingDialog();
      final result = await authRepository.getInfoFromSocialToken(
          socialToken: socialToken, socialProvider: socialProvider, auth: true);
      Get.back();
      result.fold((l) {
        appController.user?.socialAccounts
            ?.add(SocialAccount(socialProvider: socialProvider));
        updateLinkedAccounts();
      }, (r) {
        Utils.openSnackBar(title: 'error in link'.tr);
      });
    }
  }

  unlinkSocialAccount({required String socialProvider}) async {
    Utils.openLoadingDialog();
    final result = await authRepository.unlinkSocialAccount(
        socialProvider: socialProvider);
    Get.back();
    result.fold((l) {
      appController.user?.socialAccounts
          ?.removeWhere((element) => element.socialProvider == socialProvider);
      updateLinkedAccounts();
    }, (r) {
      Utils.openSnackBar(title: 'error in unlink'.tr);
    });
  }

  updateLinkedAccounts() {
    if (appController.user?.socialAccounts
            ?.indexWhere((element) => element.socialProvider == 'facebook') ==
        -1) {
      facebookConnected.value = false;
    } else {
      facebookConnected.value = true;
    }

    if (appController.user?.socialAccounts
            ?.indexWhere((element) => element.socialProvider == 'google') ==
        -1) {
      googleConnected.value = false;
    } else {
      googleConnected.value = true;
    }
  }

  deleteAccount() async {
    final result = await authRepository.deleteAccount();
    result.fold(
      (l) {
        log(l);
        logoutController.logout();
      },
      (r) {
        log(r.message);
        logoutController.logout();
      },
    );
  }

  logOut() async {
    await logoutController.logout();
  }

  changePassword() async {
    Utils.openLoadingDialog();
    final result = await authRepository.changePassword(
        oldController.text, newController.text);
    result.fold((l) {
      Get.back();
      Utils.openSnackBar(title: 'changed password successfully'.tr);
    }, (r) {
      Get.back();
      Utils.openSnackBar(
          title: 'error changing password'.tr, message: r.message!);
    });
  }

  changeLocale(String value) async {
    language.value = value;
    StorageController().lang = value;
    await Get.updateLocale(Locale(value));
  }

  getBlockedUsers() async {
    final res = await UserRepository().getUserBlackList();
    res.fold((l) {
      blockedUsers.value = l;
      loadingBlocked.value = false;
      log(l);
    }, (r) {
      log('false');
      loadingBlocked.value = false;
    });
    loadingBlocked.value = false;
  }

  unblockUser(int id) async {
    Utils.openLoadingDialog();
    final res = await UserRepository().unblockUser(id);
    Get.back();
    res.fold((l) {
      blockedUsers.removeWhere((element) => element?.id == id);
      Utils.openSnackBar(
          title: 'success'.tr, message: 'unblocked successfully'.tr);
      // return true;
    }, (r) {
      Utils.openSnackBar(title: 'failure'.tr, message: 'try again later'.tr);
      // return false;
    });
  }
}
