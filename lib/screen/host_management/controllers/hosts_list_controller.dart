import 'package:alma_chat/Model/host.dart';
import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/screen/host_management/controllers/main_host_controller.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../Model/agency.dart';
import '../../../Repository/agency_repository.dart';
import '../../../Service/util.dart';

class HostsListController extends GetxController {
  final AgencyRepository agencyRepository;
  HostsListController(this.agencyRepository);
  final mainController = Get.find<MainHostController>();
  Rx<int> selectedIndex = 2.obs;
  RxBool loading = false.obs;
  RxBool _loadingDetails = true.obs;
  Rx<Agency> agency = Agency().obs;
  RxList<User> users = <User>[].obs;
  final Rx<Host?> _host = Host().obs;
  final RxInt page = 1.obs;
  Rx<RefreshController> refreshController = RefreshController().obs;

  Host? get host => _host.value;
  bool get loadingDetails => _loadingDetails.value;
  @override
  void onInit() async {
    loading.value = true;
    fetchHosts();
    agency = mainController.agency;
    super.onInit();
  }

  fetchHostDetails(userId) async {
    _loadingDetails.value = true;
    log('requesting host details $userId');
    final result = await agencyRepository.getHostDetails('month', userId);
    result.fold((l) {
      _host.value = l;
    }, (r) {
      Utils.showToast(r.message!);
    });
    _loadingDetails.value = false;
    refresh();
  }

  fetchHosts() async {
    String type = 'all';
    switch (selectedIndex.value) {
      case 0:
        type = 'active';
        break;
      case 1:
        type = 'new';
        break;
    }
    final result =
        await agencyRepository.getHosts(type: type, page: page.value);
    result.fold((l) {
      if (l.isEmpty) {
        refreshController.value.loadNoData();
      } else {
        if (page.value == 1) {
          users.clear();
        }
        users.addAll(l);
        page.value++;
        refreshController.value.loadComplete();
      }
    }, (r) => null);
    loading.value = false;
  }

  removeHost(String uid) async {
    Utils.openLoadingDialog();
    final result = await agencyRepository.removeHost(uid);
    Get.back();
    result.fold((l) {
      Utils.showToast('success'.tr);
      users.removeWhere((element) => element.uID.toString() == uid);
      mainController.getAgencyDetails();
    }, (r) {
      Utils.showToast(r.message!);
    });
  }

  String formatDate(String date) {
    DateTime time = DateTime.parse(date);
    return '${time.day}-${time.month}-${time.year}';
  }
}
