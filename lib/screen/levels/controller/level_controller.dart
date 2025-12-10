import 'package:alma_chat/Model/attraction_level.dart';
import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:get/get.dart';

import '../../../Repository/attraction_level_repository.dart';

class LevelController extends GetxController {
  final repository = AttractionLevelRepository();
  final appController = Get.find<AppController>();
  User? user = User();
  final RxBool _loading = false.obs;
  final RxList<AttractionLevel?> levelsAll = <AttractionLevel?>[].obs;

  bool get loading => _loading.value;

  @override
  void onInit() {
    user = appController.user;
    fetchLevels();
    super.onInit();
  }

  fetchLevels() async {
    log('fetching levels');
    _loading.value = true;
    refresh();
    final result = await repository.levels();
    result.fold((l) {
      levelsAll.value = l;
      levelsAll.refresh();
      log('levels existed');
    }, (r) => log('error fetching levels ${r.message}'));
    _loading.value = false;
    log('fetching finished');
    refresh();
  }
}
