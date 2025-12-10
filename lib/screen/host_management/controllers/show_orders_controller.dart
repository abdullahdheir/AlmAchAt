import 'package:alma_chat/Repository/agency_repository.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:get/get.dart';

import '../../../Model/request.dart';
import 'main_host_controller.dart';

class ShowOrdersController extends GetxController {
  final AgencyRepository agencyRepository;
  ShowOrdersController(this.agencyRepository);
  final mainController = Get.find<MainHostController>();
  final RxBool loading = false.obs;
  final RxList<Request?> requests = <Request?>[].obs;
  @override
  void onInit() async {
    await showOrders();
    super.onInit();
  }

  showOrders() async {
    loading.value = true;
    final result = await agencyRepository.getRequestsForAgencyAdmin();
    loading.value = false;
    result.fold((l) {
      if (l.isNotEmpty) {
        requests.value = l;
      }
    }, (r) {
      Utils.showToast(r.message!);
    });
  }

  acceptOrder(String uid) async {
    Utils.openLoadingDialog();
    final result = await agencyRepository.acceptRequest(uid);
    Get.back();
    result.fold((l) {
      Utils.showToast('success'.tr);
      mainController.agency.value.hosts
          ?.removeWhere((element) => element.user?.uID.toString() == uid);
      requests.removeWhere((element) => element?.user?.uID.toString() == uid);
      mainController.getAgencyDetails();
    }, (r) {
      Utils.showToast(r.message!);
    });
  }

  declineOrder(String uid) async {
    Utils.openLoadingDialog();
    final result = await agencyRepository.declineRequest(uid);
    Get.back();
    result.fold((l) {
      Utils.showToast('success'.tr);
      mainController.agency.value.hosts
          ?.removeWhere((element) => element.user?.uID.toString() == uid);
      requests.removeWhere((element) => element?.user?.uID.toString() == uid);
    }, (r) {
      Utils.showToast(r.message!);
    });
  }
}
