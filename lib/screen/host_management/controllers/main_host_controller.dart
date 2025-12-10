import 'package:alma_chat/Repository/agency_repository.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../Model/agency.dart';
import '../../../Model/host.dart';
import '../../../Service/faileur.dart';

class MainHostController extends GetxController {
  final AgencyRepository agencyRepository;
  MainHostController(this.agencyRepository);
  RxBool loading = false.obs;
  Rx<Agency> agency = Agency().obs;
  RxList<Host> hosts = <Host>[].obs;
  final RxBool _loadingHosts = true.obs;

  set loadingHosts(bool value) {
    _loadingHosts.value = value;
  }

  bool get loadingHosts => _loadingHosts.value;

  @override
  void onInit() async {
    await getAgencyDetails();
    getHostsRecordsPagination();
    super.onInit();
  }

  RxInt pageNumber = 1.obs;
  Rx<RefreshController> refreshController = RefreshController().obs;

  getHostsRecordsPagination() async {
    final result =
        await agencyRepository.getHostsRecords(page: pageNumber.value);
    result.fold(
      (l) {
        if (l.isEmpty) {
          refreshController.value.loadNoData();
        } else {
          if (pageNumber.value == 1) {
            hosts.clear();
          }
          hosts.addAll(l);
          pageNumber.value++;
          refreshController.value.loadComplete();
        }
      },
      (r) {
        String? errorMessage = r.message!;
        refreshController.value.loadNoData();
        if (r.type != FailureType.noData) {
          refreshController.value.loadFailed();
          Utils.openSnackBar(
            title: "get hosts error".tr,
            message: errorMessage,
          );
        }
      },
    );
    _loadingHosts.value = false;
  }

  getAgencyDetails() async {
    loading.value = true;
    final result = await agencyRepository.getMyAgencyDetails();
    result.fold((l) {
      agency.value = l!;
    }, (r) {
      print(r.message);
      Utils.showToast(r.message!);
    });
    loading.value = false;
  }

  String updateHostsList() {
    List<Host> hosts = [];
    if (agency.value.hosts != null && agency.value.hosts!.isNotEmpty) {
      for (var item in agency.value.hosts!) {
        if (sortNewHost(item.createdAt!)) {
          hosts.add(item);
        }
      }
      return hosts.length.toString();
    }
    return '0';
  }

  bool sortNewHost(String date) {
    DateTime time = DateTime.parse(date);
    if (DateTime.now().difference(time) >= const Duration(days: 7)) {
      return false;
    } else {
      return true;
    }
  }
}
