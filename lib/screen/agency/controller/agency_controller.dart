import 'package:alma_chat/Model/request.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../Model/agency.dart';
import '../../../Model/invite.dart';
import '../../../Repository/agency_repository.dart';
import '../../../Service/Debug/print.dart';
import '../../../Service/util.dart';
import '../../../app_controller.dart';

class AgencyController extends GetxController {
  final AgencyRepository agencyRepository;
  AgencyController(this.agencyRepository);
  final RxMap<int, bool> agreedJoin = <int, bool>{}.obs;
  RxBool loadingAllAgencies = true.obs;
  final RxBool _loadingRecords = true.obs;
  late final RxBool userInAgency;
  TextEditingController agencyNumberTextEditing = TextEditingController();
  final RxList<Agency?> allAgencies = <Agency?>[].obs;
  final RxList<Invite?> myInvitesFromAdmin = <Invite?>[].obs;
  final RxList<Request?> meRequests = <Request?>[].obs;
  late Rx<Agency?> searchedAgency;
  AppController appController = Get.find<AppController>();

  bool get loadingRecords => _loadingRecords.value;

  @override
  void onInit() {
     getMyInvites();
    getMyRequests();
    getAllAgencies();
    userInAgency = userInAgencyCheck();
    loadingAllAgencies.value = false;
    super.onInit();
  }

  userInAgencyCheck() {
    log("User details: ${appController.user}");
    if (appController.user?.agencyId == null &&
        (appController.user?.hasAgency ?? false) == false) {
      return false.obs;
    }
    return true.obs;
  }

  getMyInvites() async {
    final result = await agencyRepository.getMyInvites();
    result.fold((l) {
      myInvitesFromAdmin.value = l;
      for (var invite in myInvitesFromAdmin) {
        agreedJoin[(invite?.agency?.uid)!] = false;
      }
    }, (r) {
      log(r.message);
    });
  }
   getMyRequests() async {
    final controller = Get.find<AppController>();
    final result = await agencyRepository.getMyRequests();
    result.fold((l) {
      meRequests.value = l;
      meRequests.refresh();
      print(meRequests.value);
      for (var request in meRequests) {
        agreedJoin[(request?.agency?.uid)!] = false;
      }
    }, (r) {
      log(r.message);
    });
  }

  getAllAgencies() async {
    final result = await agencyRepository.getListOfAgencies();
    result.fold((l) {
      allAgencies.value = l;
    }, (r) {
      Utils.showToast(r.message!);
    });
  }

  Future<bool> acceptInviteFromAdmin({required int agencyUid}) async {
    Utils.openLoadingDialog();
    final result = await agencyRepository.acceptInvite(uid: agencyUid);
    Get.back();
    return result.fold((l) {
      Utils.showToast(l);
      return true;
    }, (r) {
      Utils.showToast(r.message.toString());
      return false;
    });
  }

  Future<bool> sendRequestJoinToAgency({required int agencyUid}) async {
    Utils.openLoadingDialog();
    final result = await agencyRepository.sendRequestToAgency(uid: agencyUid);
    Get.back();
    return result.fold((l) {
       getMyRequests();
     Utils.openSnackBar(
          title:"ملاحظة", message: "تم ارسال الطلب بنجاح");
      return true;
    }, (r) {
     
      Utils.openSnackBar(
          title:r.message!, message: r.message!);
      return false;
    });
  }

  Future<bool> getAgencyByUid({required String? uidText}) async {
    int? uid = int.tryParse(uidText ?? '0');
    Utils.openLoadingDialog();
    final res = await agencyRepository.getAgencyByUid(uid ?? 0);
    // bool temp = false;
    Get.back();
    return res.fold((l) {
      searchedAgency = l.obs;
      return true;
    }, (r) {
      Utils.openSnackBar(title: 'no search results'.tr);
      return false;
    });
  }

  Future<bool> validateSearch() async {
    if (agencyNumberTextEditing.text.trim().isEmpty) {
      Utils.openSnackBar(title: 'enter right uid'.tr);
      return false;
    } else {
      bool res = await getAgencyByUid(uidText: agencyNumberTextEditing.text);
      return res;
    }
  }

  validateInviteUser({required int agencyUid}) async {
    if (!(agreedJoin[agencyUid])!) {
      Utils.openSnackBar(title: 'confirm join before'.tr);
    } else {
      bool successJoin = await acceptInviteFromAdmin(agencyUid: agencyUid);
      if (successJoin) {
        userInAgency.value = true;
        myInvitesFromAdmin.clear();
      }
    }
  }
}
