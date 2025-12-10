import 'package:alma_chat/Model/room_transaction.dart';
import 'package:alma_chat/Repository/room_transaction_repository.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../../Service/faileur.dart';

class RoomTransactionController extends GetxController {
  final RxBool _loading = true.obs;
  final RxList<RoomTransaction> transactions = <RoomTransaction>[].obs;
  final roomChatController = Get.find<RoomChatController>();

  bool get loading => _loading.value;

  set loading(bool value) {
    _loading.value = value;
  }

  final RxString selectedType = 'day'.obs;

  @override
  void onInit() {
    fetchTransactionPaginate();
    super.onInit();
  }

  RxInt pageNumber = 1.obs;
  Rx<RefreshController> refreshController = RefreshController().obs;

  fetchTransactionPaginate() async {
    if (pageNumber.value == 1) {
      _loading.value = true;
    }
    log('fetching transactions for room ${roomChatController.room.value?.id}');
    if (roomChatController.room.value?.id == null) return;
    final result = await RoomTransactionRepository().getTransactions(
        type: selectedType.value,
        page: pageNumber.value,
        roomId: roomChatController.room.value!.id!.toString());

    log('page number:$pageNumber');

    result.fold(
      (l) {
      
        if (l.isEmpty) {
          refreshController.value.loadNoData();
        } else {
          if (pageNumber.value == 1) {
            transactions.clear();
          }
          transactions.addAll(l);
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
            title: "get transaction error".tr,
            message: errorMessage,
          );
        }
      },
    );
    transactions.refresh();
    _loading.value = false;
    refresh();
  }
}
