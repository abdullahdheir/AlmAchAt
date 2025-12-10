import 'dart:convert';

import 'package:alma_chat/Model/country.dart';
import 'package:alma_chat/Repository/auth_repository.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/storage_controller.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/injections.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Service/Router/routes.dart';
import '../../../../Service/util.dart';

class RegisterController extends GetxController {
  final AuthRepository repository = sl<AuthRepository>();
  final RxList<Country?> countries = <Country?>[].obs;
  final AppController appController = Get.find<AppController>();
final StorageController storageController = Get.put(StorageController());
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  final RxString _gender = 'male'.obs;
  final RxBool _isLoading = false.obs;
  final RxString _errorMessage = ''.obs;
  final RxBool _agreed = false.obs;
  final Rx<Country?> _selectedCountry = Country().obs;
  final RxInt _countryId = 0.obs;

  final RxBool _confirm = false.obs;

  final RxBool _isComplete = false.obs;

  bool get isComplete => _isComplete.value;

  Country? get selectedCountry => _selectedCountry.value;

  String get errorMessage => _errorMessage.value;

  bool get isLoading => _isLoading.value;

  int get countryId => _countryId.value;

  String get gender => _gender.value;

  bool get agreed => _agreed.value;

  bool get confirm => _confirm.value;

  set countryId(int value) => _countryId.value = value;

  set gender(String value) => _gender.value = value;

  set agreed(bool value) => _agreed.value = value;

  set isComplete(bool value) => _isComplete.value = value;

  set confirm(bool value) => _confirm.value = value;

  @override
  void onInit() {
    _initCountries();

    super.onInit();
  }

  _initCountries() {
    final AppController appController = Get.find<AppController>();
    countries.value = appController.allCountries;
    if (countries.isNotEmpty) _selectedCountry.value = countries[0];
    _countryId.value = _selectedCountry.value!.id!;
  }

  selectCountry(value) {
    for (var item in countries) {
      if (item!.id! == int.parse(value)) {
        _selectedCountry.value = item;
        _countryId.value = item.id!;
      }
    }
  }

  signUp() async {
    if (firstNameController.text.isEmpty) {
      Utils.showToast("usernameIsRequired".tr);
    } else if (lastNameController.text.isEmpty) {
      Utils.showToast("phoneNumberIsRequired".tr);
    } else if (!(phoneController.text.trim()).isPhoneNumber) {
      Utils.showToast("invalidPhoneNumber".tr);
    } else if (passwordController.text.isEmpty) {
      Utils.showToast("passwordIsRequired".tr);
    } else if (passwordController.text != confirmController.text) {
      Utils.showToast("passwordIsNotMatch".tr);
      passwordController.clear();
      confirmController.clear();
    } else {
      Utils.openLoadingDialog();
      log('country is $countryId');
      final signupRes = await repository.signup(
        firstNameController.text,
        lastNameController.text,
        passwordController.text,
        countryId,
        phoneController.text,
        gender,
      );
      signupRes.fold((l) async {
        appController.setUser = l;
        appController.token.value = l.accessToken!;
        appController.userId.value = l.id!;
        storageController.accessToken=l.accessToken!;
         storageController.userId=l.id!;
          await  Utils. storeString(l.accessToken!,l.id!);
         final sharedoref = await SharedPreferences.getInstance();
      sharedoref.setString("accessToken", l.accessToken!);
      sharedoref.setInt("userId", l.id!);
        await appController.closeConnection();
        appController.connect();
     
        Get.offAllNamed(AppRoute.CNGRATES);
      }, (r) => Utils.showToast(r.message!));
      if (Get.isDialogOpen!) Get.back();
    }
  }
}
