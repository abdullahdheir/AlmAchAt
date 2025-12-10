import 'dart:developer';

import 'package:alma_chat/Model/country.dart';
import 'package:alma_chat/Repository/user_repository.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../Model/user.dart';
import '../../../../Service/util.dart';
import '../../../Service/Router/routes.dart';

class CompleteInfoController extends GetxController {
  final RxList<Country?> countries = <Country?>[].obs;

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();

  final confirmController = TextEditingController();
  final RxString _gender = 'male'.obs;
  final RxBool _isLoading = false.obs;
  final RxString _errorMessage = ''.obs;
  final RxBool _agreed = false.obs;
  final Rx<Country?> _selectedCountry = Country().obs;
  final RxInt _countryId = 1.obs;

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
  Future<void> onInit() async {
    // await _fetchCountries();
    _initCountries();
    _initArgs();
    // final AppController appController = Get.find<AppController>();
    // countries.value = appController.allCountries;

    super.onInit();
  }

  _initArgs() {
    if (Get.arguments == null) return;
    firstNameController.text = Get.arguments[0];
    lastNameController.text = Get.arguments[1];
  }

  _initCountries() {
    final AppController appController = Get.find<AppController>();
    countries.value = appController.allCountries;
    _selectedCountry.value = countries[0];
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

  completeInfo() async {
    if (firstNameController.text.isEmpty || lastNameController.text.isEmpty) {
      return;
    }
    AppController appController = Get.find<AppController>();
    Utils.openLoadingDialog();

    final userToUpdate = User(
      gender: _gender.value,
      countryId: _countryId.value,
      country: _selectedCountry.value,
      firstName: firstNameController.text,
      lastName: lastNameController.text,
    );
    final updateRes =
        await UserRepository().updateUser(userToUpdate, false, false);
    updateRes.fold((l) {
      appController.updateUser(newUser: l);
      Get.offAllNamed(AppRoute.MAIN_HOME);
    }, (r) {
      log(r.message.toString());
      Utils.openSnackBar(
          title: r.type.toString(), message: r.message.toString());
    });
    await appController.closeConnection();
    await appController.connect();
    Get.back();
  }
}
