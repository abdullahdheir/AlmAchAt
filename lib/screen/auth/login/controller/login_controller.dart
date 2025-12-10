import 'dart:convert';
import 'dart:io';

import 'package:alma_chat/Repository/auth_repository.dart';
import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/Service/storage_controller.dart';
import 'package:alma_chat/data/local_data_sources/user_datasource.dart';
import 'package:alma_chat/injections.dart' as di;
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Model/country.dart';
import '../../../../Model/user.dart';
import '../../../../Service/Debug/print.dart';
import '../../../../Service/util.dart';
import '../../../../app_controller.dart';
import '../../../../injections.dart';
import '../../../room/controller/room_chat_controller.dart';

class LoginController extends GetxController {
  final AuthRepository authRepository;
  final StorageController storageController;
  final LocalUserDataSource localUserDataSource;
  LoginController(
      this.authRepository, this.storageController, this.localUserDataSource);
  @override
  Future<void> onInit() async {
    _initCountries();

    super.onInit();
  }

  final AppController appController = Get.find<AppController>();

  final RxList<Country?> countries = <Country?>[].obs;

  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  final RxInt _countryId = 0.obs;
  final RxBool _isComplete = false.obs;
  final RxString _errorMessage = ''.obs;
  final RxBool _isLoading = false.obs;

  final Rx<Country?> _selectedCountry = Country().obs;

  Country? get selectedCountry => _selectedCountry.value;

  String get errorMessage => _errorMessage.value;

  bool get isComplete => _isComplete.value;

  int get countryId => _countryId.value;

  bool get isLoading => _isLoading.value;

  set countryId(int value) => _countryId.value = value;

  signIn() async {
    if (phoneController.text.isEmpty) {
      Utils.openSnackBar(title: "phoneNumberIsRequired");
    } else if (passwordController.text.isEmpty) {
      Utils.openSnackBar(title: "passwordIsRequired");
    } else {
      Utils.openLoadingDialog();
      final loginRes = await authRepository.login(
        phoneController.text,
        passwordController.text,
      );
      loginRes.fold((l) async {
        appController.setUser = l;
        storageController.userId = l.id!;
        //اضافة سطر جديد
        storageController.user = json.encode(l.toJson());
        storageController.accessToken = l.accessToken!;
        appController.token.value = l.accessToken!;
        appController.userId.value = l.id!;
        await Utils.storeString(l.accessToken!, l.id!);
        appController.closeConnection();
        appController.connect();
        await di.sl.reset(dispose: true);
        await initInjections();
        Get.offAllNamed(AppRoute.MAIN_HOME);
      }, (r) => Utils.showToast(r.message!));
      if (Get.isDialogOpen!) Get.back();
    }
  }

  _initCountries() {
    countries.value = appController.allCountries;
    _selectedCountry.value = countries[0];
    _countryId.value = _selectedCountry.value!.id!;
  }

  logout() async {
    Utils.openLoadingDialog();
    final res = await authRepository.logout();
    //final res = await _authController.logout();
    res.fold((l) {
      appController.setUser = User();
      appController.token.value = '';
      StorageController().removeAll();
      Utils.openSnackBar(title: l.tr);
    }, (r) async {
      appController.setUser = User();
      storageController.removeAll();

      final externalStore = await getExternalStorageDirectory();
      externalStore!.delete(recursive: true);

      // Utils.openSnackBar(title: 'خطأ في تسجيل الخروج'.tr, message: r.message!);
    });
    try {
      RoomChatController roomChatCont = Get.find<RoomChatController>();
      roomChatCont.leave();
    } catch (e) {
      log('No Room');
    }
    Get.offAllNamed(AppRoute.Auth);
  }

  selectCountry(value) {
    for (var item in countries) {
      log("country item :$item");
      if (item!.id! == int.parse(value)) {
        _selectedCountry.value = item;
        _countryId.value = item.id!;
      }
    }
  }
}
